import 'package:flutter/material.dart';
import 'package:joomia/screens/payment_screen.dart'; // Adjust import path

class CheckoutScreen extends StatelessWidget {
  // Example data — replace with your real cart/order data
  final double totalAmount = 2500.0; // KES 2,500.00
  final String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';

  CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.green[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Order summary card
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Amount:'),
                        Text(
                          'KES ${totalAmount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Order ID: $orderId'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // The "link/button" that navigates to the M-Pesa form
            ElevatedButton.icon(
              onPressed: () {
                // Navigate to PaymentScreen with amount and orderId
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PaymentScreen(amount: totalAmount, orderId: orderId),
                  ),
                );
              },
              icon: const Icon(Icons.phone_android, size: 28),
              label: const Text(
                'Pay with M-Pesa',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
            ),

            const SizedBox(height: 16),

            // Optional: Text explanation
            const Center(
              child: Text(
                'You will be asked to enter your phone number and confirm payment via prompt',
                style: TextStyle(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
