import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy Policy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Last updated: October 2023\n\n'
              '1. Introduction\n'
              'Welcome to Kartly. We respect your privacy and are committed to protecting your personal data.\n\n'
              '2. Data We Collect\n'
              'We may collect personal identification information (Name, email address, phone number, etc.).\n\n'
              '3. How We Use Your Data\n'
              'We use your data to process orders, manage your account, and email you with special offers.\n\n'
              '4. Security\n'
              'We value your trust in providing us your Personal Information, thus we are striving to use commercially acceptable means of protecting it.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
