import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:kumes_kontolu/models/prediction_result.dart';
import 'package:kumes_kontolu/services/ai_service.dart';

class ApiAiService implements AiService {
  final String baseUrl;

  ApiAiService({required this.baseUrl});

  @override
  Future<PredictionResult> predict(
    Uint8List imageBytes, {
    String? filename,
  }) async {
    final uri = Uri.parse('$baseUrl/predict');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(
        http.MultipartFile.fromBytes(
          'file', // API expects "file" field
          imageBytes,
          filename: filename ?? 'image.jpg', // Use provided filename or default
        ),
      );

    // Set 15 second timeout
    final response = await request.send().timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      final jsonResponse = jsonDecode(responseBody);
      return PredictionResult(
        labelKey: jsonResponse['label_key'],
        confidence: (jsonResponse['confidence'] as num).toDouble(),
      );
    } else {
      throw Exception('AI servisine ulaşılamıyor. HTTP ${response.statusCode}');
    }
  }
}
