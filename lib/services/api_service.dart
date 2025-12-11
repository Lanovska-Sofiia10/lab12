import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio()
      ..httpClientAdapter = IOHttpClientAdapter(
        onHttpClientCreate: (client) {
          client.badCertificateCallback = (cert, host, port) => true;
          return client;
        },
      );
  }

  final String baseUrl = "https://lab12.requestcatcher.com/test";

  Future<void> sendData(Map<String, dynamic> data) async {
    try {
      await _dio.post(baseUrl, data: data);
      print("Дані надіслано успішно!");
    } catch (e) {
      print("Помилка запиту: $e");
    }
  }
}
