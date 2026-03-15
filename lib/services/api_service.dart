import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../utils/app_constants.dart';

/// Custom exception for API errors with a descriptive message.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException: $message (status: $statusCode)';
}

/// Responsible for making HTTP requests and handling low-level response logic.
///
/// Throws [ApiException] for any error (network, server, or unexpected).
class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetches the raw JSON list of all products from the FakeStore API.
  Future<List<dynamic>> getProducts() async {
    final uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.productsEndpoint}');

    try {
      final response = await _client.get(uri).timeout(
        const Duration(seconds: 15),
      );

      // Successful response
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is List) return decoded;
        throw const ApiException('Unexpected response format from server.');
      }

      // Server-side error
      throw ApiException(
        'Server error: ${response.statusCode}',
        statusCode: response.statusCode,
      );
    } on ApiException {
      rethrow; // Already handled, pass up
    } on SocketException {
      throw const ApiException(
        'No internet connection. Please check your network and try again.',
      );
    } on HttpException {
      throw const ApiException('Could not reach the server. Please try again.');
    } on FormatException {
      throw const ApiException('Failed to parse server response.');
    } catch (e) {
      throw ApiException('Unexpected error: $e');
    }
  }
}
