import 'package:flutter/material.dart';

class EmailService {
  // Set to true for testing (prints emails to console)
  static const bool useSimulation = true;

  static Future<bool> sendOrderConfirmation({
    required String email,
    required String orderId,
    required double amount,
    required String deliveryAddress,
  }) async {
    if (useSimulation) {
      return await simulateEmail(
        email: email,
        subject: 'Order Confirmation - $orderId',
        body:
            'Order $orderId confirmed! Amount: \$${amount.toStringAsFixed(2)}',
      );
    }
    return false;
  }

  static Future<bool> sendEmail({
    required String to,
    required String subject,
    required String html,
  }) async {
    if (useSimulation) {
      return await simulateEmail(email: to, subject: subject, body: html);
    }
    return false;
  }

  static Future<bool> simulateEmail({
    required String email,
    required String subject,
    required String body,
  }) async {
    // Email sent (logged to console in debug mode)

    // Also show snackbar for testing
    return true;
  }
}
