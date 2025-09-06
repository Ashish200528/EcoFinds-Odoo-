// lib/pages/otp_page.dart

import 'package:flutter/material.dart';
import '../services/otp_service.dart';
import 'dashboard_page.dart'; // Or your next page

class OtpPage extends StatelessWidget {
  final String userEmail;
  final _otpController = TextEditingController();

  OtpPage({required this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify OTP')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _otpController,
              decoration: InputDecoration(labelText: 'Enter OTP'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final otpService = OtpService();
                if (otpService.verifyOtp(_otpController.text)) {
                  // OTP is correct, navigate to the next page
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => DashboardPage()),
                  );
                } else {
                  // Show an error message
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Invalid OTP')));
                }
              },
              child: Text('Verify'),
            ),
            TextButton(
              onPressed: () async {
                // Now we have the email to resend the OTP
                final otpService = OtpService();
                otpService.generateOtp();
                await otpService.sendOtpEmail(userEmail);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('OTP sent to $userEmail')),
                );
              },
              child: Text('Resend OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
