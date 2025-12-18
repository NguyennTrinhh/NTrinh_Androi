import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Service class để lấy tin tức từ News API
class ApiService {
  ApiService._(); // Private constructor

  static const String _apiKey = "2fe7ae0013f04482801d4dab9654b450";
  static const String _baseUrl = "https://newsapi.org/v2";
  
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  /// Lấy danh sách tin tức nổi bật
  /// 
  /// [country] - Mã quốc gia (mặc định: us)
  /// Trả về danh sách bài viết hoặc throw Exception nếu lỗi
  static Future<List<dynamic>> fetchNews({String country = 'us'}) async {
    try {
      final response = await _dio.get(
        '/top-headlines',
        queryParameters: {
          'country': country,
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'ok') {
          return data['articles'] ?? [];
        }
        throw Exception(data['message'] ?? 'Unknown error');
      }
      
      throw Exception('Failed to load news: ${response.statusCode}');
    } on DioException catch (e) {
      debugPrint('DioException: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      debugPrint('Error fetching news: $e');
      rethrow;
    }
  }

  /// Tìm kiếm tin tức theo từ khóa
  static Future<List<dynamic>> searchNews(String query) async {
    try {
      final response = await _dio.get(
        '/everything',
        queryParameters: {
          'q': query,
          'apiKey': _apiKey,
          'sortBy': 'publishedAt',
        },
      );

      if (response.statusCode == 200) {
        return response.data['articles'] ?? [];
      }
      
      throw Exception('Failed to search news');
    } on DioException catch (e) {
      debugPrint('DioException: ${e.message}');
      throw Exception('Network error: ${e.message}');
    }
  }
}
