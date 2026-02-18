import 'dart:convert';
import 'package:http/http.dart' as http;

class MpesaService {
  static const String consumerKey =
      'hCQEpCy8XCsBAlXGHVL9kdR130ObXXRu8XZkPk2H62QEHi6S';
  static const String consumerSecret =
      'qJJcSojQjmKSphNGA6yRIYODGdCBRIWBS9zGLVMpfWApEWQ8G7cE7MyUPdnEUSxG';
  static const String passKey =
      'bfb279f9aa9bdbcf158e97dd71a467cd2e0c893059b10f78e6b72ada1ed2c919';
  static const String shortCode = '174379';
  static const String callbackUrl = 'https://your-backend.com/mpesa-callback';

  static Future<String> _getAccessToken() async {
    final auth = base64Encode(utf8.encode('$consumerKey:$consumerSecret'));
    final uri = Uri.parse(
      'https://sandbox.safaricom.co.ke/oauth/v1/generate?grant_type=client_credentials',
    );

    try {
      final response = await http
          .get(uri, headers: {'Authorization': 'Basic $auth'})
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['access_token'] as String;
      } else {
        throw Exception(
          'Token failed: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> sendStkPush({
    required String phoneNumber,
    required double amount,
    required String orderId,
    String transactionDesc = 'Joomia Payment',
  }) async {
    try {
      final token = await _getAccessToken();

      final now = DateTime.now().toUtc();
      final timestamp =
          '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';

      final password = base64Encode(
        utf8.encode('$shortCode$passKey$timestamp'),
      );

      String phone = phoneNumber.trim().replaceAll(' ', '');
      if (phone.startsWith('0')) phone = '254${phone.substring(1)}';

      final body = jsonEncode({
        'BusinessShortCode': shortCode,
        'Password': password,
        'Timestamp': timestamp,
        'TransactionType': 'CustomerPayBillOnline',
        'Amount': amount.toInt().toString(),
        'PartyA': phone,
        'PartyB': shortCode,
        'PhoneNumber': phone,
        'CallBackURL': callbackUrl,
        'AccountReference': orderId,
        'TransactionDesc': transactionDesc,
      });

      final response = await http.post(
        Uri.parse(
          'https://sandbox.safaricom.co.ke/mpesa/stkpush/v1/processrequest',
        ),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['ResponseCode'] == '0') {
        return {
          'success': true,
          'message':
              'STK Push sent! Check your phone for PIN prompt (sandbox PIN usually 123456)',
          'checkoutRequestId': data['CheckoutRequestID'],
        };
      } else {
        return {
          'success': false,
          'message':
              'Failed: ${data['errorMessage'] ?? data['ResponseDescription'] ?? response.body}',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'STK Push error: $e'};
    }
  }
}
