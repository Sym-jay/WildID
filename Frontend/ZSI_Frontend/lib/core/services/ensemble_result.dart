import '../../shared/models/index.dart';

/// Result from ensemble prediction with all 3 models
class EnsembleIdentificationResult {
  final IdentificationResult? ensembleResult;
  final List<IdentificationResult> efficientnetResults;
  final List<IdentificationResult> resnetResults;
  final List<IdentificationResult> mobilenetResults;
  final String modelType; // 'ensemble', 'single', 'offline-single'
  final double ensembleAccuracy; // Overall ensemble accuracy %

  EnsembleIdentificationResult({
    required this.ensembleResult,
    required this.efficientnetResults,
    required this.resnetResults,
    required this.mobilenetResults,
    required this.modelType,
    required this.ensembleAccuracy,
  });

  /// Get top prediction from ensemble
  String? getTopPrediction() => ensembleResult?.label;

  /// Get ensemble confidence
  double getEnsembleConfidence() => ensembleResult?.confidence ?? 0.0;

  /// Get model with highest confidence from each model
  Map<String, IdentificationResult?> getIndividualTopPredictions() {
    return {
      'efficientnet': efficientnetResults.isNotEmpty
          ? efficientnetResults.first
          : null,
      'resnet': resnetResults.isNotEmpty ? resnetResults.first : null,
      'mobilenet': mobilenetResults.isNotEmpty ? mobilenetResults.first : null,
    };
  }

  /// Check if ensemble prediction matches individual models
  bool isModelConsensus() {
    final ensemble = ensembleResult?.label;
    if (ensemble == null) return false;

    int matches = 0;
    if (efficientnetResults.isNotEmpty &&
        efficientnetResults.first.label == ensemble) {
      matches++;
    }
    if (resnetResults.isNotEmpty && resnetResults.first.label == ensemble) {
      matches++;
    }
    if (mobilenetResults.isNotEmpty &&
        mobilenetResults.first.label == ensemble) {
      matches++;
    }

    return matches >= 2; // At least 2 models agree
  }

  /// Create from JSON response
  factory EnsembleIdentificationResult.fromJson(Map<String, dynamic> json) {
    final ensembleData = _normalizeEnsembleData(json['ensemble']);
    final individualModels = _normalizeMap(json['individual_models']);

    final efficientnetResults = _parseModelResults(
      json['efficientnet'],
      individualModels?['efficientnet'],
    );
    final resnetResults = _parseModelResults(
      json['resnet'],
      individualModels?['resnet'],
    );
    final mobilenetResults = _parseModelResults(
      json['mobilenet'],
      individualModels?['mobilenet'],
    );

    return EnsembleIdentificationResult(
      ensembleResult: ensembleData != null ? _toResult(ensembleData) : null,
      efficientnetResults: efficientnetResults,
      resnetResults: resnetResults,
      mobilenetResults: mobilenetResults,
      modelType: json['model_type'] as String? ?? 'ensemble',
      ensembleAccuracy: (json['ensemble_accuracy'] as num?)?.toDouble() ?? 0.75,
    );
  }

  static Map<String, dynamic>? _normalizeMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, item) => MapEntry(key.toString(), item));
    }
    return null;
  }

  static Map<String, dynamic>? _normalizeEnsembleData(dynamic ensemble) {
    final data = _normalizeMap(ensemble);
    if (data == null) return null;
    if (!data.containsKey('label') && data.containsKey('species')) {
      data['label'] = data['species'];
    }
    return data;
  }

  static List<IdentificationResult> _parseModelResults(
    dynamic directResults,
    dynamic individualModelPayload,
  ) {
    final normalizedDirect = _parseResultList(directResults);
    if (normalizedDirect.isNotEmpty) {
      return normalizedDirect;
    }

    final modelData = _normalizeMap(individualModelPayload);
    if (modelData == null) {
      return const [];
    }

    final topK = _parseResultList(modelData['top_5']);
    if (topK.isNotEmpty) {
      return topK;
    }

    final species = modelData['species'];
    final confidence = modelData['confidence'];
    if (species is String && confidence != null) {
      return [
        _toResult({'label': species, 'confidence': confidence}),
      ];
    }

    return const [];
  }

  static List<IdentificationResult> _parseResultList(dynamic payload) {
    if (payload is! List) return const [];

    return payload
        .whereType<Map>()
        .map(
          (item) => _toResult(
            item.map((key, value) => MapEntry(key.toString(), value)),
          ),
        )
        .toList();
  }

  static IdentificationResult _toResult(Map<String, dynamic> data) {
    final labelValue = data['label'] ?? data['species'];
    final confidenceValue = data['confidence'];

    if (labelValue is! String || labelValue.trim().isEmpty) {
      throw const FormatException('Missing label/species in ensemble response');
    }

    if (confidenceValue is! num) {
      throw const FormatException('Missing confidence in ensemble response');
    }

    return IdentificationResult(
      label: labelValue.trim(),
      confidence: confidenceValue.toDouble(),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
    'ensemble': ensembleResult != null
        ? {
            'label': ensembleResult!.label,
            'confidence': ensembleResult!.confidence,
          }
        : null,
    'efficientnet': efficientnetResults
        .map((r) => {'label': r.label, 'confidence': r.confidence})
        .toList(),
    'resnet': resnetResults
        .map((r) => {'label': r.label, 'confidence': r.confidence})
        .toList(),
    'mobilenet': mobilenetResults
        .map((r) => {'label': r.label, 'confidence': r.confidence})
        .toList(),
    'model_type': modelType,
    'ensemble_accuracy': ensembleAccuracy,
  };
}
