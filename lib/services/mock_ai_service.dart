import 'dart:typed_data';
import 'dart:math';

import 'package:kumes_kontolu/models/prediction_result.dart';
import 'package:kumes_kontolu/services/ai_service.dart';

class MockAiService implements AiService {
  @override
  Future<PredictionResult> predict(
    Uint8List imageBytes, {
    String? filename,
  }) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay

    final random = Random();
    String labelKey;
    double confidence;

    // Check filename for keywords (case-insensitive)
    if (filename != null) {
      final lowerFilename = filename.toLowerCase();
      if (lowerFilename.contains('healthy')) {
        labelKey = 'healthy';
        confidence = 0.85 + random.nextDouble() * 0.14; // 0.85 to 0.99
      } else if (lowerFilename.contains('cocci') ||
          lowerFilename.contains('coccidiosis')) {
        labelKey = 'cocci';
        confidence = 0.85 + random.nextDouble() * 0.14; // 0.85 to 0.99
      } else {
        // Fallback to random behavior
        labelKey = random.nextBool() ? 'healthy' : 'cocci';
        confidence = 0.50 + random.nextDouble() * 0.45; // 0.50 to 0.95
      }
    } else {
      // No filename provided, use random behavior
      labelKey = random.nextBool() ? 'healthy' : 'cocci';
      confidence = 0.50 + random.nextDouble() * 0.45; // 0.50 to 0.95
    }

    return PredictionResult(labelKey: labelKey, confidence: confidence);
  }
}
