import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';

class ApiService {

  final Dio dio = DioClient().dio;

  Future<Response> getUsers() async {
    return await dio.get('/users');
  }

  Future<Response> login(String email, String password) async {

    return await dio.post(
      '/login',
      data: {
        "email": email,
        "password": password
      },
    );
  }
}