class ErrorResponse {
  String? message;
  int? statusCode;

  ErrorResponse({this.message, this.statusCode});

  ErrorResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    statusCode = json['status_code']; // Adjust based on actual API
  }
}
