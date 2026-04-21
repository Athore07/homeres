import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../logging/app_logger.dart';

class ApiClient {
  final http.Client _httpClient;

  ApiClient(this._httpClient);

  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    AppLogger.info('GET request: $url');

    final response = await _httpClient
        .get(url)
        .timeout(Duration(seconds: ApiConstants.timeoutDuration.inSeconds));
    AppLogger.info(
      'Response status: ${response.statusCode} - ${response.body}',
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    AppLogger.info('POST request: $url with data: $data');

    final response = await _httpClient
        .post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        )
        .timeout(Duration(seconds: ApiConstants.timeoutDuration.inSeconds));
    AppLogger.info(
      'Response status: ${response.statusCode} - ${response.body}',
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to post data');
    }
  }
}
