import 'package:flutter/material.dart';
import 'package:untitled3/services/auth_service.dart';
import 'package:untitled3/widgets/custom_button.dart';
import 'package:untitled3/widgets/custom_input.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final u = AuthService().currentUser;
    _nameController = TextEditingController(text: u?.name ?? '');
    _emailController = TextEditingController(text: u?.email ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CustomInput(
              controller: _nameController,
              label: 'Full Name',
              hint: 'Name',
              prefixIcon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            CustomInput(
              controller: _emailController,
              label: 'Email Address',
              hint: 'Email',
              prefixIcon: Icons.email_outlined,
            ),
            const Spacer(),
            CustomButton(
              text: 'Save Changes',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile updated successfully!')),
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
