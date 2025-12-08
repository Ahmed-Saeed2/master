import 'package:flutter/material.dart';
import '../file_service.dart';
import 'SignInScreen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _usernameController = TextEditingController();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  String _message = '';

  void _changePassword() async {
    final username = _usernameController.text.trim();
    final oldPassword = _oldPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();

    const String departmentPlaceholder = 'Unknown';

    if (username.isEmpty || oldPassword.isEmpty || newPassword.isEmpty) {
      setState(() => _message = 'الرجاء ملء جميع الحقول.');
      return;
    }

    bool isValid = await checkValue(username, oldPassword);

    if (isValid) {

      await save(username, newPassword, departmentPlaceholder);

      setState(() => _message = 'تم تغيير كلمة المرور بنجاح!');

      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const SignInScreen()),
              (Route<dynamic> route) => false,
        );
      }
    } else {
      setState(() => _message = 'الاسم أو كلمة المرور القديمة غير صحيحة.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تغيير كلمة المرور')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'الاسم (المستخدم)'),
            ),
            TextField(
              controller: _oldPasswordController,
              decoration: const InputDecoration(labelText: 'كلمة السر القديمة'),
              obscureText: true,
            ),
            TextField(
              controller: _newPasswordController,
              decoration: const InputDecoration(labelText: 'كلمة السر الجديدة'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            if (_message.isNotEmpty)
              Text(_message, style: TextStyle(color: _message.contains('بنجاح') ? Colors.green : Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _changePassword,
              child: const Text('تغيير كلمة المرور'),
            ),
          ],
        ),
      ),
    );
  }
}