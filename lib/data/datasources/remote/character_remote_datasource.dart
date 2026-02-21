import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../models/character_model.dart';
import '../../../core/constants/api_constants.dart';

class CharacterRemoteDataSource {
  final Dio _dio;

  CharacterRemoteDataSource({Dio? dio})
      : _dio = dio ?? _createDio();

  static Dio _createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
      },
    ));
    
    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ));
    }
    
    return dio;
  }

  Future<CharactersResponse> getCharacters({int page = 1}) async {
    try {
      final response = await _dio.get(
        ApiConstants.charactersEndpoint,
        queryParameters: {'page': page},
      );
      return CharactersResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (kDebugMode) {
        print('DioException: ${e.type} - ${e.message}');
        print('Response: ${e.response}');
        print('Error: ${e.error}');
      }
      
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw NetworkException('No internet connection');
      }
      
      if (e.response?.statusCode != null) {
        throw NetworkException('Server error: ${e.response?.statusCode}');
      }
      
      throw NetworkException('Failed to fetch characters: ${e.message ?? "Unknown error"}');
    } catch (e) {
      if (kDebugMode) {
        print('Unknown error: $e');
      }
      throw NetworkException('Unexpected error: $e');
    }
  }
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  
  @override
  String toString() => message;
}
