import 'dart:typed_data';

import 'package:kumes_kontolu/models/prediction_result.dart';

abstract class AiService {
  Future<PredictionResult> predict(Uint8List imageBytes, {String? filename});
}
