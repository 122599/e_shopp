import 'package:flutter/material.dart';
import '../services/google_auth_service.dart';

class GoogleButton extends StatelessWidget {
  final Function(String?) onResult;

  const GoogleButton({super.key, required this.onResult});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () async {
        final googleAuth = GoogleAuthService();
        final user = await googleAuth.signInWithGoogle();
        if (user != null) {
          onResult(null);
        }
      },
      icon: const Icon(Icons.g_mobiledata, size: 24),
      label: const Text('Sign in with Google'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    );
  }
}
