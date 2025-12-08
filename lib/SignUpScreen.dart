import 'package:flutter/material.dart';
import '../file_service.dart';
import 'SignInScreen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _departmentController = TextEditingController();
  String _message = '';

  void _saveUser() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final department = _departmentController.text.trim();

    if (username.isEmpty || password.isEmpty || department.isEmpty) {
      setState(() => _message = 'الرجاء ملء جميع الحقول.');
      return;
    }

    try {
      await save(username, password, department);
      setState(() => _message = 'تم التسجيل بنجاح!');

      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const SignInScreen()),
        );
      }

    } catch (e) {
      setState(() => _message = 'حدث خطأ أثناء الحفظ: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل مستخدم جديد')),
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
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'كلمة السر'),
              obscureText: true,
            ),
            TextField(
              controller: _departmentController,
              decoration: const InputDecoration(labelText: 'التخصص'),
            ),
            const SizedBox(height: 20),
            if (_message.isNotEmpty)
              Text(_message, style: TextStyle(color: _message.contains('بنجاح') ? Colors.green : Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _saveUser,
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }
}