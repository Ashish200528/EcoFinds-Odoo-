// lib/services/otp_service.dart

import 'dart:math';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class OtpService {
  String? _otp;
  static final OtpService _instance = OtpService._internal();

  factory OtpService() {
    return _instance;
  }

  OtpService._internal();

  String generateOtp() {
    final random = Random();
    _otp = (100000 + random.nextInt(900000)).toString();
    return _otp!;
  }

  Future<void> sendOtpEmail(String recipientEmail) async {
    final smtpServer = gmail('securebank11@gmail.com', 'ibfttotgvdnnztkr');

    // Create the email message
    final message = Message()
      ..from = Address('securebank11@gmail.com', 'EcoFinds')
      ..recipients.add(recipientEmail)
      ..subject = 'EcoFinds - OTP Verification'
      ..text = 'Your OTP for EcoFinds is: ${_otp!}';

    try {
      final sendReport = await send(message, smtpServer);
      print('Message sent: ' + sendReport.toString());
    } on MailerException catch (e) {
      print('Message not sent: ${e.message}');
      for (var p in e.problems) {
        print('Problem: ${p.code}: ${p.msg}');
      }
    }
  }

  bool verifyOtp(String enteredOtp) {
    return _otp == enteredOtp;
  }
}
