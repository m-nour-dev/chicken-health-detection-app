import 'package:kumes_kontolu/services/ai_service.dart';
import 'package:kumes_kontolu/services/mock_ai_service.dart';
import 'package:kumes_kontolu/services/api_ai_service.dart';
import 'package:kumes_kontolu/config/app_config.dart';

class AiServiceFactory {
  // Set to true for development/testing, false for production with real API
  static const bool useMock = true;

  static AiService create() {
    if (useMock) {
      return MockAiService();
    } else {
      return ApiAiService(baseUrl: AppConfig.baseUrl);
    }
  }
}
