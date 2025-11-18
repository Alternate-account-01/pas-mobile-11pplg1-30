import 'dart:io';
import 'package:http/io_client.dart';
import 'package:http/http.dart' as http;

class ClientNetwork {
  static const String baseUrl = "https://mediadwi.com/api/";

  static const String productsEndpoint = '/products';
  static const String registerUrl = 'https://mediadwi.com/api/latihan/register-user';
  static const String loginUrl = 'https://mediadwi.com/api/latihan/login';

  static Future<http.Response> postData(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse(baseUrl + endpoint);

    final ioc = HttpClient()
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
    final client = IOClient(ioc);
    return await client.post(url, body: body);
  }
  
}

