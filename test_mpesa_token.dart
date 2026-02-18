import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final key = 'hCQEpCy8XCsBAlXGHVL9kdR130ObXXRu8XZkPk2H62QEHi6S';
  final secret =
      'qJJcSojQjmKSphNGA6yRIYODGdCBRIWBS9zGLVMpfWApEWQ8G7cE7MyUPdnEUSxG';

  final auth = base64Encode(utf8.encode('$key:$secret'));

  try {
    final response = await http.get(
      Uri.parse(
        'https://sandbox.safaricom.co.ke/oauth/v1/generate?grant_type=client_credentials',
      ),
      headers: {'Authorization': 'Basic $auth'},
    );

    print('Status: ${response.statusCode}');
    print('Body: ${response.body}');
  } catch (e) {
    print('Error: $e');
  }
}
