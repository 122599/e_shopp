import 'dart:convert';
import 'package:http/http.dart' as http;

class SmsService {
  // Toggle modes
  static const bool _useSimulation = true;   // For testing without real SMS
  static const bool _useTwilio = false;      // Set true if using Twilio

  // Africa's Talking credentials
  static const String apiKey = 'YOUR_AFRICAS_TALKING_API_KEY';
  static const String username = 'YOUR_AFRICAS_TALKING_USERNAME';
  static const String shortCode = 'YOUR_SHORT_CODE';

  // Twilio credentials
  static const String accountSid = 'YOUR_TWILIO_ACCOUNT_SID';
  static const String authToken = 'YOUR_TWILIO_AUTH_TOKEN';
  static const String twilioPhoneNumber = 'YOUR_TWILIO_PHONE_NUMBER';

  /// Generic SMS sender
  static Future<bool> sendSms({
    required String phoneNumber,
    required String message,
  }) async {
    // Simulation mode
    if (_useSimulation) {
      return await simulateSms(phoneNumber: phoneNumber, message: message);
    }

    // Format phone number (Kenya default)
    String formattedPhone = phoneNumber.replaceAll(RegExp(r'[\s\-+]'), '');
    if (formattedPhone.length == 10 && formattedPhone.startsWith('0')) {
      formattedPhone = '254${formattedPhone.substring(1)}';
    }

    // Twilio mode
    if (_useTwilio) {
      return await _sendTwilioSms(formattedPhone: formattedPhone, message: message);
    }

    // Africa's Talking mode
    try {
      final response = await http.post(
        Uri.parse('https://api.africastalking.com/version1/messaging'),
        headers: {
          'apiKey': apiKey,
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'username': username,
          'to': formattedPhone,
          'message': message,
          'from': shortCode,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = json.decode(response.body);
        final recipients = data['SMSMessageData']['Recipients'];
        if (recipients != null && recipients.isNotEmpty) {
          final status = recipients[0]['status'];
          print('Africa\'s Talking SMS status: $status');
          return status == 'Success';
        }
      } else {
        print('Africa\'s Talking error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Africa\'s Talking exception: $e');
    }

    return false;
  }

  /// Twilio SMS
  static Future<bool> _sendTwilioSms({
    required String formattedPhone,
    required String message,
  }) async {
    try {
      final credentials = base64Encode(utf8.encode('$accountSid:$authToken'));
      final response = await http.post(
        Uri.parse('https://api.twilio.com/2010-04-01/Accounts/$accountSid/Messages.json'),
        headers: {'Authorization': 'Basic $credentials'},
        body: {
          'To': formattedPhone,
          'From': twilioPhoneNumber,
          'Body': message,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Twilio SMS sent successfully');
        return true;
      } else {
        print('Twilio error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Twilio exception: $e');
    }
    return false;
  }

  /// Payment confirmation SMS
  static Future<bool> sendPaymentConfirmation({
    required String phoneNumber,
    required String orderId,
    required double amount,
  }) async {
    final message =
        'Payment confirmed for order $orderId, amount KES ${amount.toStringAsFixed(2)}. Thank you for shopping with Joomia!';
    return await sendSms(phoneNumber: phoneNumber, message: message);
  }

  /// COD confirmation SMS
  static Future<bool> sendCodConfirmation({
    required String phoneNumber,
    required String orderId,
    required double amount,
    required String deliveryAddress,
  }) async {
    final message =
        'Joomia: Your order #$orderId has been placed! '
        'Amount: KSh ${amount.toStringAsFixed(2)}. '
        'Payment: Cash on Delivery. '
        'We will deliver to: $deliveryAddress. '
        'Thank you for shopping with us!';
    return await sendSms(phoneNumber: phoneNumber, message: message);
  }

  /// Admin notification SMS
  static Future<bool> sendCodAdminNotification({
    required String adminPhone,
    required String orderId,
    required String customerName,
    required String customerPhone,
    required double amount,
    required String deliveryAddress,
  }) async {
    final message =
        'Joomia Admin: New COD Order #$orderId! '
        'Customer: $customerName ($customerPhone). '
        'Amount: KSh ${amount.toStringAsFixed(2)}. '
        'Address: $deliveryAddress. '
        'Please prepare for delivery.';
    return await sendSms(phoneNumber: adminPhone, message: message);
  }

  /// Simulation mode
  static Future<bool> simulateSms({
    required String phoneNumber,
    required String message,
  }) async {
    print('\n=== SIMULATED SMS ===');
    print('To: $phoneNumber');
    print('Message: $message');
    print('======================\n');
    return true;
  }
}
