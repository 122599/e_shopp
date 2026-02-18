import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class StripeService {
  // Stripe API keys - From https://dashboard.stripe.com/
  static const String publishableKey =
      'pk_live_51T1Tc7CmkBgGZiYvUpw7vjGASFHMoBLBvyPQq2BnqKC410rAK4B792q6YRznTc7kjngi9pDZPOibISp6egXXCEqq00YxSOfOi1';
  static const String backendUrl = 'https://your-backend.com/create-payment-intent'; // Replace with your actual backend URL

  // Set to true to use simulation mode (no real charges)
  static const bool useSimulation = true;

  // Initialize Stripe with publishable key
  static void initialize() {
    Stripe.publishableKey = publishableKey;
  }

  // Create a payment intent (via backend or simulation)
  static Future<Map<String, dynamic>?> createPaymentIntent({
    required double amount,
    required String currency,
  }) async {
    if (useSimulation) {
      return simulatePaymentIntent(amount: amount, currency: currency);
    }

    try {
      final response = await http.post(
        Uri.parse(backendUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'amount': (amount * 100).toInt(),
          'currency': currency.toLowerCase(),
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'success': true,
          'clientSecret': data['clientSecret'], // Adjust based on your backend response keys
          'paymentIntentId': data['paymentIntentId'], // Optional, adjust if needed
        };
      } else {
        return {'success': false, 'message': 'Failed to create payment intent: ${response.body}'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  // Present the Stripe payment sheet
  static Future<Map<String, dynamic>> presentPaymentSheet({
    required String clientSecret,
  }) async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Joomia',
          style: ThemeMode.system,
          billingDetailsCollectionConfiguration:
              const BillingDetailsCollectionConfiguration(
                name: CollectionMode.always,
                email: CollectionMode.always,
              ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      return {'success': true, 'message': 'Payment successful'};
    } catch (e) {
      return {'success': false, 'message': 'Payment cancelled or failed: $e'};
    }
  }

  // Process payment - creates intent and presents sheet
  static Future<Map<String, dynamic>> processPayment({
    required double amount,
    required String currency,
  }) async {
    if (useSimulation) {
      return simulatePayment(amount: amount, currency: currency);
    }

    // Create payment intent
    final intentResult = await createPaymentIntent(
      amount: amount,
      currency: currency,
    );

    if (intentResult == null || intentResult['success'] != true) {
      return intentResult ??
          {'success': false, 'message': 'Failed to create payment'};
    }

    // Present payment sheet
    return await presentPaymentSheet(
      clientSecret: intentResult['clientSecret'],
    );
  }

  // Simulation mode - mock payment
  static Future<Map<String, dynamic>> simulatePayment({
    required double amount,
    required String currency,
  }) async {
    // Simulate processing delay
    await Future.delayed(const Duration(seconds: 2));

    return {
      'success': true,
      'message': 'Payment successful! (Simulation mode)',
      'amount': amount,
      'currency': currency,
    };
  }

  // Simulation mode - mock payment intent
  static Future<Map<String, dynamic>> simulatePaymentIntent({
    required double amount,
    required String currency,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return {
      'success': true,
      'clientSecret':
          'pi_mock_${DateTime.now().millisecondsSinceEpoch}_secret_mock',
      'paymentIntentId': 'pi_mock_${DateTime.now().millisecondsSinceEpoch}',
    };
  }
}