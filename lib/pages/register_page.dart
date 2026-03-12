import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../blocks/auth/auth_block.dart';
import '../blocks/auth/auth_event.dart';
import '../blocks/auth/auth_state.dart';
import 'main_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MainPage()),
          );
        }

        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("register".tr()),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "email".tr(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "password".tr(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(
                        RegisterEvent(
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                        ),
                      );
                },
                child: Text("register".tr()),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Text("🇰🇿", style: TextStyle(fontSize: 24)),
                    onPressed: () {
                      context.setLocale(const Locale('kk'));
                    },
                  ),
                  IconButton(
                    icon: const Text("🇷🇺", style: TextStyle(fontSize: 24)),
                    onPressed: () {
                      context.setLocale(const Locale('ru'));
                    },
                  ),
                  IconButton(
                    icon: const Text("🇬🇧", style: TextStyle(fontSize: 24)),
                    onPressed: () {
                      context.setLocale(const Locale('en'));
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}