import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        title: Text(
          'signUp'.tr(),
          style: const TextStyle(
            fontFamily: 'Suwannaphum',
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: SignupForm(),
      ),
    );
  }
}

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('success'.tr()),
          content: Text('accountCreated'.tr()),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        HomeScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                    transitionDuration: const Duration(milliseconds: 500),
                  ),
                );
              },
              child: Text('close'.tr()),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Full Name
          TextFormField(
            decoration: _inputDecoration('fullName'.tr()),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'pleaseEnterName'.tr();
              }
              if (!RegExp(r'^[A-Z]').hasMatch(value) &&
                  context.locale.languageCode == 'en') {
                return 'nameMustStartUppercase'.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Email
          TextFormField(
            decoration: _inputDecoration('email'.tr()),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'pleaseEnterEmail'.tr();
              }
              if (!value.contains('@')) {
                return 'emailMustContain'.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Password
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            decoration: _inputDecoration('password'.tr()),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'pleaseEnterPassword'.tr();
              }
              if (value.length < 6) {
                return 'passwordTooShort'.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Confirm Password
          TextFormField(
            obscureText: true,
            decoration: _inputDecoration('confirmPassword'.tr()),
            validator: (value) {
              if (value != _passwordController.text) {
                return 'passwordsNotMatch'.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: 24),

          // Sign Up Button
          ElevatedButton(
            onPressed: _submitForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text('signUp'.tr(), style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
