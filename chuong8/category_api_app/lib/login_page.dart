import 'package:category_api_app/login_response.dart';
import 'package:category_api_app/member_repository.dart';
import 'package:category_api_app/session_helper.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final String title;
  const LoginPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Form(
        child: Column(
          children: [
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Password'),
            ),
            ElevatedButton.icon(
              onPressed: _login,
              label: Text('Login'),
              icon: Icon(Icons.login),
            ),
            if (_error != null) Text(_error!),
          ],
        ),
      ),
    );
  }

  void _login() async {
    LoginResponse? response = await MemberRepository.login(
      _emailController.text.trim(),
      _passwordController.text,
    );
    if (response != null) {
      if (response.success) {
        //Lưu token để dùng cho các lần gọi API sau
        await SessionHelper.save(_emailController.text.trim(), response.token!);
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(response.message)));
        Navigator.pop(context, true);
      } else {
        setState(() {
          _error = response.message;
        });
      }
    } else {
      setState(() {
        _error = 'Invalid';
      });
    }
  }
}
