import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  static const String _baseUrl = 'http://98.95.127.12:5000/api';

  Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Future<Response<dynamic>> verifyPassword(
    Map<String, dynamic> body,
  ) {
    return _dio.post<dynamic>(
      '$_baseUrl/auth/verify-password',
      data: body,
      options: Options(
        headers: const {
          'Content-Type': 'application/json',
        },
      ),
    );
  }

  Future<Response<dynamic>> getAllVendors() async {
    final headers = await _getHeaders();
    return _dio.get<dynamic>(
      '$_baseUrl/vendors/get-all-vendors',
      options: Options(headers: headers),
    );
  }

  Future<Response<dynamic>> approveVendor(
    int vendorId,
    String password,
  ) async {
    final headers = await _getHeaders();
    return _dio.post<dynamic>(
      '$_baseUrl/auth/vendors/$vendorId/approve-vendor',
      data: {
        'password': password,
        'status': 'APPROVED',
      },
      options: Options(headers: headers),
    );
  }

  Future<Response<dynamic>> createWeddingLead(
    Map<String, dynamic> body,
  ) async {
    final headers = await _getHeaders();
    return _dio.post<dynamic>(
      '$_baseUrl/admin/wedding-create-leads',
      data: body,
      options: Options(headers: headers),
    );
  }
}


