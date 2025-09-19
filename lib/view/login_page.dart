import 'package:doanquocthong_mobiletest_nexlab/bloc/login/login_bloc.dart';
import 'package:doanquocthong_mobiletest_nexlab/data/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login/login_event.dart';
import '../bloc/login/login_state.dart';
import 'contact_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    return BlocProvider(
      create: (_) => LoginBloc(ApiService()),
      child: Scaffold(
        body: Center(
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state.status == LoginStatus.success) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ContactsPage()),
                );
              } else if (state.status == LoginStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error)),
                );
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 150, right: 30, left: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Đăng Nhập',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 30),
                    // TextField input email
                    TextField(
                      controller: emailCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    // Space
                    const SizedBox(height: 16),
                    // TextField input password
                    TextField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: 'Mật khẩu',
                          border: const OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock)
                      ),
                    ),
                    // Space
                    const SizedBox(height: 20),
                    state.status == LoginStatus.loading
                        ? const CircularProgressIndicator()
                        : ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.resolveWith<Color>(
                              (states) {
                            if (states.contains(MaterialState.pressed)) {
                              return Colors.blueGrey;
                            }
                            return Colors.blue;
                          },
                        ),
                        foregroundColor: MaterialStateProperty.all(Colors.white),
                      ),
                      onPressed: () {
                        context.read<LoginBloc>().add(
                            LoginSubmitted(emailCtrl.text, passCtrl.text));
                      },
                      child: const Text('Đăng nhập'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}