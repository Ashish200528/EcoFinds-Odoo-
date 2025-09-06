// In lib/services/api_service.dart
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'YOUR_NODEJS_BACKEND_URL';

  // Example method for a GET request
  Future<http.Response> getRequest(String endpoint) {
    final url = Uri.parse('$_baseUrl/$endpoint');
    return http.get(url);
  }
}
