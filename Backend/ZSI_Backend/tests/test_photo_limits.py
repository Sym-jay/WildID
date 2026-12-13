"""Limits on photos per caller and in total (photo_limits.py)."""

import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from photo_limits import BUSY_MESSAGE, TOO_MANY_MESSAGE, PhotoLimiter, client_address


class FakeClock:
    def __init__(self):
        self.now = 1000.0

    def __call__(self):
        return self.now


class PhotoLimiterTest(unittest.TestCase):
    def setUp(self):
        self.clock = FakeClock()
        self.limiter = PhotoLimiter(per_minute=3, per_hour=5, global_per_hour=8, clock=self.clock)

    def send(self, caller, n):
        return [self.limiter.check(caller) for _ in range(n)]

    def test_a_burst_is_refused_then_allowed_after_a_minute(self):
        self.assertEqual(self.send('a', 3), [None] * 3)
        message, wait = self.limiter.check('a')
        self.assertEqual(message, TOO_MANY_MESSAGE)
        self.assertTrue(0 < wait <= 61)
        self.clock.now += wait
        self.assertIsNone(self.limiter.check('a'))

    def test_hourly_limit_per_caller(self):
        for _ in range(5):
            self.assertIsNone(self.limiter.check('a'))
            self.clock.now += 61
        message, wait = self.limiter.check('a')
        self.assertEqual(message, TOO_MANY_MESSAGE)
        self.clock.now += wait
        self.assertIsNone(self.limiter.check('a'))

    def test_callers_are_counted_separately(self):
        self.send('a', 3)
        self.assertIsNotNone(self.limiter.check('a'))
        self.assertIsNone(self.limiter.check('b'))

    def test_refused_photos_do_not_count(self):
        self.send('a', 3)
        self.send('a', 50)  # all refused
        self.clock.now += 61
        self.assertIsNone(self.limiter.check('a'))

    def test_total_cap_over_many_addresses(self):
        for i in range(8):
            self.assertIsNone(self.limiter.check(f'10.0.0.{i}'))
        message, wait = self.limiter.check('10.0.0.99')
        self.assertEqual(message, BUSY_MESSAGE)
        self.clock.now += wait
        self.assertIsNone(self.limiter.check('10.0.0.99'))

    def test_limits_from_environment(self):
        os.environ['ZSI_PHOTO_LIMIT_PER_MINUTE'] = '7'
        os.environ['ZSI_PHOTO_LIMIT_GLOBAL_PER_HOUR'] = 'not a number'
        try:
            limiter = PhotoLimiter.from_env()
        finally:
            del os.environ['ZSI_PHOTO_LIMIT_PER_MINUTE']
            del os.environ['ZSI_PHOTO_LIMIT_GLOBAL_PER_HOUR']
        self.assertEqual(limiter.per_minute, 7)
        self.assertEqual(limiter.global_per_hour, 3000)


class ClientAddressTest(unittest.TestCase):
    def test_last_forwarded_entry_is_trusted_not_the_first(self):
        # A caller can put anything first; Cloud Run appends the real address.
        headers = {'X-Forwarded-For': '1.2.3.4, 203.0.113.7'}
        self.assertEqual(client_address(headers, '169.254.1.1'), '203.0.113.7')

    def test_without_forwarding_uses_the_socket_address(self):
        self.assertEqual(client_address({}, '198.51.100.2'), '198.51.100.2')

    def test_proxy_hops_from_environment(self):
        os.environ['ZSI_TRUSTED_PROXY_HOPS'] = '2'
        try:
            headers = {'X-Forwarded-For': 'spoofed, 203.0.113.7, 35.1.1.1'}
            self.assertEqual(client_address(headers, None), '203.0.113.7')
        finally:
            del os.environ['ZSI_TRUSTED_PROXY_HOPS']
