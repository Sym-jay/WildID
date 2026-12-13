"""
Limits on how many photos the server will identify.

The API key ships inside the app, so anyone can copy it out of the APK and
send photos from a script. Every photo runs the model on Cloud Run, which is
paid for by the minute. These limits bound that cost:

- per caller (by IP address): a short burst limit and an hourly limit;
- for everyone together: an hourly limit, against a script spread over many
  addresses.

Counts are kept in process memory, so each instance enforces its own and a
restart clears them. That is enough to cap cost; it is not an account system.
"""

import os
import threading
import time
from collections import deque
from functools import wraps
from typing import Callable, Deque, Dict, Optional, Tuple

# Generous per caller: mobile networks in India often put many phones behind
# one shared address (carrier-grade NAT), e.g. a whole landing centre.
DEFAULT_PER_MINUTE = 30
DEFAULT_PER_HOUR = 300
DEFAULT_GLOBAL_PER_HOUR = 3000
# Callers forgotten once this many are tracked and they have been quiet for
# an hour, so a flood of addresses cannot grow memory without bound.
_PRUNE_AT = 10_000

BUSY_MESSAGE = "The server is busy. Try again in a few minutes."
TOO_MANY_MESSAGE = "Too many photos in a short time. Wait a minute and try again."


def _env_int(name: str, default: int) -> int:
    try:
        value = int(os.getenv(name, ""))
    except ValueError:
        return default
    return value if value > 0 else default


class PhotoLimiter:
    def __init__(
        self,
        per_minute: int = DEFAULT_PER_MINUTE,
        per_hour: int = DEFAULT_PER_HOUR,
        global_per_hour: int = DEFAULT_GLOBAL_PER_HOUR,
        clock: Callable[[], float] = time.monotonic,
    ):
        self.per_minute = per_minute
        self.per_hour = per_hour
        self.global_per_hour = global_per_hour
        self._clock = clock
        self._lock = threading.Lock()
        self._callers: Dict[str, Deque[float]] = {}
        self._all: Deque[float] = deque()

    @classmethod
    def from_env(cls) -> "PhotoLimiter":
        return cls(
            per_minute=_env_int("ZSI_PHOTO_LIMIT_PER_MINUTE", DEFAULT_PER_MINUTE),
            per_hour=_env_int("ZSI_PHOTO_LIMIT_PER_HOUR", DEFAULT_PER_HOUR),
            global_per_hour=_env_int(
                "ZSI_PHOTO_LIMIT_GLOBAL_PER_HOUR", DEFAULT_GLOBAL_PER_HOUR
            ),
        )

    @staticmethod
    def _drop_older(times: Deque[float], cutoff: float) -> None:
        while times and times[0] <= cutoff:
            times.popleft()

    def check(self, caller: str) -> Optional[Tuple[str, int]]:
        """Count one photo from [caller]. Returns None if allowed, otherwise
        (message for the user, seconds to wait). A refused photo is not
        counted, so waiting is always enough to be let through again."""
        now = self._clock()
        hour_ago = now - 3600
        with self._lock:
            self._drop_older(self._all, hour_ago)
            if len(self._all) >= self.global_per_hour:
                wait = int(self._all[0] - hour_ago) + 1
                return BUSY_MESSAGE, wait

            times = self._callers.get(caller)
            if times is None:
                if len(self._callers) >= _PRUNE_AT:
                    self._prune(hour_ago)
                times = self._callers[caller] = deque()
            self._drop_older(times, hour_ago)

            if len(times) >= self.per_hour:
                return TOO_MANY_MESSAGE, int(times[0] - hour_ago) + 1
            minute_ago = now - 60
            recent = sum(1 for t in times if t > minute_ago)
            if recent >= self.per_minute:
                first_recent = next(t for t in times if t > minute_ago)
                return TOO_MANY_MESSAGE, int(first_recent - minute_ago) + 1

            times.append(now)
            self._all.append(now)
            return None

    def _prune(self, hour_ago: float) -> None:
        for caller in [c for c, t in self._callers.items() if not t or t[-1] <= hour_ago]:
            del self._callers[caller]


def client_address(headers, remote_addr: Optional[str]) -> str:
    """The caller's IP address.

    Cloud Run's front end appends the address it saw to X-Forwarded-For, so
    the last entry is the real one; earlier entries are whatever the caller
    sent and cannot be trusted. Behind another proxy (a load balancer), set
    ZSI_TRUSTED_PROXY_HOPS to the number of proxies.
    """
    hops = _env_int("ZSI_TRUSTED_PROXY_HOPS", 1)
    forwarded = [p.strip() for p in headers.get("X-Forwarded-For", "").split(",") if p.strip()]
    if len(forwarded) >= hops:
        return forwarded[-hops]
    return remote_addr or "unknown"


photo_limiter = PhotoLimiter.from_env()


def refuse_if_over_limit():
    """Count one photo from the current request's caller. Returns a 429
    response to send back if they are over a limit, otherwise None."""
    from flask import jsonify, request

    refused = photo_limiter.check(client_address(request.headers, request.remote_addr))
    if refused is None:
        return None
    message, wait = refused
    response = jsonify({"error": message})
    response.status_code = 429
    response.headers["Retry-After"] = str(wait)
    return response


def limit_photos(f):
    """Flask decorator for refuse_if_over_limit.

    Put it below @require_api_key, so calls without the key are refused
    before they count against anyone.
    """

    @wraps(f)
    def wrapper(*args, **kwargs):
        return refuse_if_over_limit() or f(*args, **kwargs)

    return wrapper
