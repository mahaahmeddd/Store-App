import 'package:dio/dio.dart';

class ApiService {
  final String _baseUrl = 'https://fakestoreapi.com/';
  final Dio _dio = Dio();

  /// GET request
  Future<dynamic> get({required String endPoint}) async {
    try {
      final response = await _dio.get('$_baseUrl$endPoint');

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          'There is a problem with the status code ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<dynamic> post({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        '$_baseUrl$endPoint',
        data: data,
        options: Options(
          headers: headers ?? {"Content-Type": "application/json"},
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception(
          'There is a problem with the status code ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.response?.data ?? e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
