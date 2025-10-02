import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String? newsApiKey = dotenv.env['NEWS_API_KEY'];
  static String? newsApiBaseUrl = dotenv.env['NEWS_API_BASE_URL'];
}
