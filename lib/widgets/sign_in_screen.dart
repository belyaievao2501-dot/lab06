import 'package:flutter/material.dart';
import './reset_password_screen.dart';
import './sign_up_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Center(
                      child: Image.network(
                        "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                        width: 200,
                      ),
                    ),
                    const SizedBox(height: 32.0),

                    // Заголовок по центру
                    const Center(
                      child: Text(
                        'Вхід',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 32.0),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text ('Електронна пошта', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8.0),

              const TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'example@example.com',
                  border: OutlineInputBorder(),

                ),
              ),

              const SizedBox (height: 16.0),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text ('Пароль', style: TextStyle(fontWeight: FontWeight.bold)),
              ),

              const TextField (
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  hintText: '*****',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height:32.0),

              SizedBox(
                height: 48,
                width: MediaQuery.of(context).size.width * 0.5,
                child: ElevatedButton(
                  onPressed: () => {
                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) {
                        return const AlertDialog(
                          title: Text('Повідомлення'),
                          content: Text("Потрібно впровадити"),
                        );
                      },
                    )
                  },
                  child: const Text("Ввійти"),
                ),
              ),

              const SizedBox(height: 16.0),

              SizedBox(
                height: 48,
                width: MediaQuery.of(context).size.width *0.5,
                child: ElevatedButton(
                  onPressed: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpScreen()),
                    )
                  },
                  child: const Text("Зареєструватись"),
                ),
              ),

                    const SizedBox(height: 16.0),

                    SizedBox(
                      height: 48,
                      width: MediaQuery.of(context).size.width *0.5,
                      child: ElevatedButton(
                        onPressed: () => {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ResetPasswordScreen()),
                          )
                        },
                        child: const Text("Скинути пароль"),
                      ),
                    ),
                    const SizedBox(height: 24.0),

          ],
        ),
      ),
            ),
        ),
    ),
    );
  }
}