import 'package:get/get.dart';
import '../models/error_response.dart';

class BaseClient extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl =
        'https://api.laravel-backend.com/api'; // Replace with actual URL
    httpClient.timeout = const Duration(seconds: 30);

    // Request Modifier
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';
      // Add Auth Token here if needed
      return request;
    });

    // Response Modifier
    httpClient.addResponseModifier((request, response) {
      Get.log('Status Code: ${response.statusCode}');
      Get.log('Body: ${response.body}');
      return response;
    });
  }

  // Generic handled GET
  Future<dynamic> getSafe(String url) async {
    try {
      final response = await get(url);
      return _processResponse(response);
    } catch (e) {
      throw ErrorResponse(message: 'Connection Error', statusCode: 500);
    }
  }

  // Generic handled POST
  Future<dynamic> postSafe(String url, dynamic body) async {
    try {
      final response = await post(url, body);
      return _processResponse(response);
    } catch (e) {
      throw ErrorResponse(message: 'Connection Error', statusCode: 500);
    }
  }

  dynamic _processResponse(Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      // Parse Laravel error structure
      if (response.body is Map && response.body['message'] != null) {
        throw ErrorResponse(
          message: response.body['message'],
          statusCode: response.statusCode,
        );
      }
      throw ErrorResponse(
        message: 'Unknown Error',
        statusCode: response.statusCode,
      );
    }
  }
}
