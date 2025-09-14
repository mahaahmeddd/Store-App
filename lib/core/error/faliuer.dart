import 'dart:io';
import 'package:dio/dio.dart';

abstract class Faliuer {
  final String errorMessage;
  Faliuer(this.errorMessage);
}

class ServerFaliuer extends Faliuer {
  ServerFaliuer(super.errorMessage);

  factory ServerFaliuer.fromDioException({required DioException dioexception}) {
    return switch (dioexception.type) {
      DioExceptionType.connectionTimeout => ServerFaliuer(
        'Connection timeout with API server',
      ),

      DioExceptionType.sendTimeout => ServerFaliuer(
        'Send timeout with API server',
      ),

      DioExceptionType.receiveTimeout => ServerFaliuer(
        'Receive timeout with API server',
      ),

      DioExceptionType.badCertificate => ServerFaliuer(
        'Invalid certificate from the server',
      ),

      DioExceptionType.badResponse => ServerFaliuer.fromResponse(
        dioexception.response!.statusCode!,
        dioexception.response!.data,
      ),

      DioExceptionType.cancel => ServerFaliuer(
        'Request to the server was cancelled',
      ),

      DioExceptionType.connectionError =>
        dioexception.error is SocketException
            ? ServerFaliuer('No Internet connection')
            : ServerFaliuer('Connection error, please try again later'),

      DioExceptionType.unknown =>
        dioexception.error is SocketException
            ? ServerFaliuer('No Internet connection')
            : ServerFaliuer(
                'Unexpected error occurred, please try again later',
              ),
    };
  }

  factory ServerFaliuer.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFaliuer(response['error']['message']);
    } else if (statusCode == 404) {
      return ServerFaliuer('Your request not found, please try again later!');
    } else if (statusCode == 500) {
      return ServerFaliuer('Internal server error, please try again later!');
    } else {
      return ServerFaliuer('Oops, there was an error, please try again');
    }
  }
}
