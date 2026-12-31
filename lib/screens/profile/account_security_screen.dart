import 'package:flutter/material.dart';
import 'package:untitled3/widgets/custom_button.dart';
import 'package:untitled3/widgets/custom_input.dart';

class AccountSecurityScreen extends StatefulWidget {
  const AccountSecurityScreen({super.key});

  @override
  State<AccountSecurityScreen> createState() => _AccountSecurityScreenState();
}

class _AccountSecurityScreenState extends State<AccountSecurityScreen> {
  final _oldPass = TextEditingController();
  final _newPass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account Security')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CustomInput(
              controller: _oldPass,
              label: 'Current Password',
              hint: '••••••••',
              isPassword: true,
            ),
            const SizedBox(height: 16),
            CustomInput(
              controller: _newPass,
              label: 'New Password',
              hint: '••••••••',
              isPassword: true,
            ),
            const Spacer(),
            CustomButton(
              text: 'Update Password',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password updated successfully!')),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
