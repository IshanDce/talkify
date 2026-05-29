import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Change this to your backend's base URL
  // Android emulator uses 10.0.2.2 to reach host machine's localhost
  // iOS simulator can use localhost directly
  static const String _baseUrl = 'http://10.0.2.2:3000/api';

  static String? _accessToken;
  static String? _refreshToken;

  /// Returns the current access token (if any).
  static String? get accessToken => _accessToken;

  /// Returns the current refresh token (if any).
  static String? get refreshTokenVal => _refreshToken;

  /// Persist tokens to SharedPreferences so they survive app restarts.
  static Future<void> _persistTokens() async {
    final prefs = await SharedPreferences.getInstance();
    if (_accessToken != null) await prefs.setString('accessToken', _accessToken!);
    if (_refreshToken != null) await prefs.setString('refreshToken', _refreshToken!);
  }

  /// Load tokens from SharedPreferences.
  static Future<void> loadTokens() async {
    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString('accessToken');
    _refreshToken = prefs.getString('refreshToken');
  }

  /// Clear tokens (logout).
  static Future<void> clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
  }

  /// Build headers, optionally including the auth token.
  static Map<String, String> _headers({bool auth = false}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (auth && _accessToken != null) {
      headers['Authorization'] = 'Bearer $_accessToken';
    }
    return headers;
  }

  /// Generic GET request.
  static Future<Map<String, dynamic>> get(String path, {bool auth = false}) async {
    final uri = Uri.parse('$_baseUrl$path');
    final response = await http.get(uri, headers: _headers(auth: auth));
    return _handleResponse(response);
  }

  /// Generic POST request.
  static Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = false,
  }) async {
    final uri = Uri.parse('$_baseUrl$path');
    final response = await http.post(
      uri,
      headers: _headers(auth: auth),
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  /// Handle response, parse JSON, throw on error.
  static Map<String, dynamic> _handleResponse(http.Response response) {
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }
    throw ApiException(
      statusCode: response.statusCode,
      message: body['error'] as String? ?? 'Unknown error',
    );
  }

  // ─── Auth endpoints ────────────────────────────────────────────────

  /// POST /api/auth/send-otp
  static Future<Map<String, dynamic>> sendOtp(String phone) async {
    return post('/auth/send-otp', body: {'phone': phone});
  }

  /// POST /api/auth/verify-otp
  /// Pass the [fcmToken] obtained from FirebaseMessaging.
  static Future<Map<String, dynamic>> verifyOtp(
    String phone,
    String otp, {
    String? fcmToken,
  }) async {
    final body = <String, dynamic>{
      'phone': phone,
      'otp': otp,
    };
    if (fcmToken != null) {
      body['fcmToken'] = fcmToken;
    }
    final result = await post('/auth/verify-otp', body: body);
    // Save the tokens returned by the backend
    if (result['accessToken'] != null) {
      _accessToken = result['accessToken'] as String;
      _refreshToken = result['refreshToken'] as String;
      await _persistTokens();
    }
    return result;
  }

  /// POST /api/auth/refresh — get a new access token using the refresh token.
  static Future<void> refreshAccessToken() async {
    if (_refreshToken == null) return;
    final result = await post('/auth/refresh', body: {
      'refreshToken': _refreshToken,
    });
    _accessToken = result['accessToken'] as String;
    _refreshToken = result['refreshToken'] as String;
    await _persistTokens();
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;
  const ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';
}