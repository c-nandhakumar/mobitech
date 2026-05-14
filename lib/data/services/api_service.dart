import 'package:http/http.dart' as http;

class ApiService {
  static String uri = "https://fakestoreapi.com";
  Future<http.Response> get({required String endPoint}) async {
    try {
      final response = await http.get(Uri.parse("$uri$endPoint"));

      return response;
    } catch (e) {
      throw Exception("Error in fetching api endPoint $endPoint");
    }
  }
}
