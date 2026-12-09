import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'auth_submit_button.dart';
import 'auth_text_field.dart';

class AuthFormSection extends StatefulWidget {
  const AuthFormSection({
    super.key,
    required this.isLoading,
    required this.onSubmit,
  });

  final bool isLoading;
  final void Function(String email, String password, bool isLogin) onSubmit;

  @override
  State<AuthFormSection> createState() => _AuthFormSectionState();
}

class _AuthFormSectionState extends State<AuthFormSection> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPassVisible = true;
  bool isLogin = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  void _submit() {
    if (formKey.currentState!.validate()) {
      widget.onSubmit(
        emailController.text.trim(),
        passwordController.text.trim(),
        isLogin,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isLogin ? 'Login' : 'Create account',
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: AppColors.dark,),),
            const SizedBox(height: 24),
            _label('Email'),
            AuthTextField(controller: emailController, hint: 'example@gmail.com', icon: Icons.mail_outline_rounded,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This Field is Required';
                }
                return null;
              },
            ),
            const SizedBox(height: 18),
            _label('Password'),
            AuthTextField(
              controller: passwordController, hint: '********', icon: Icons.lock_outline_rounded, obscure: isPassVisible,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This Field is Required';
                } else if (value.length < 8) {
                  return 'At least 8 Characters';
                }
                return null;
              },
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isPassVisible = !isPassVisible;
                  });
                },
                icon: isPassVisible
                    ? const Icon(Icons.visibility_off_outlined)
                    : const Icon(Icons.visibility_outlined),
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 32),
            AuthSubmitButton(
              isLogin: isLogin,
              isLoading: widget.isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: 18),
            Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin;
                  });
                },
                child: Text(
                  isLogin
                      ? "Don't have an account? Create one"
                      : 'Already have an account? Login',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}