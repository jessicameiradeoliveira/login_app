import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:login_app/features/login/pages/signUp_page.dart';
import 'package:url_launcher/url_launcher.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  void signUp() {
    if (formKey.currentState!.validate()) {
      String identifier = identifierController.text;
      String password = passwordController.text;

      print('Email ou Usuário: $identifier');
      print('Senha: $password');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Login realizado!')));
    }
  }

  void _linkFacebook() async {
    final Uri url = Uri.parse('https://www.facebook.com');
    if (!await launchUrl(url)) {
      print('Erro ao abrir o Facebook');
    }
  }

  void _linkApple() async {
    final Uri url = Uri.parse('https://www.apple.com');
    if (!await launchUrl(url)) {
      print('Erro ao abrir a Apple');
    }
  }

  void _linkGoogle() async {
    final Uri url = Uri.parse('https://www.google.com');
    if (!await launchUrl(url)) {
      print('Erro ao abrir o Google');
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Colors.white),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 150,
              left: 40,
              right: 40,
              bottom: 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Login to your account',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Poppins',
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                ),

                const SizedBox(height: 50),

                TextFormField(
                  controller: identifierController,
                  style: const TextStyle(
                    color: Color.fromRGBO(79, 106, 90, 100),
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(200, 214, 207, 100),
                    labelText: 'E-mail or Username',
                    labelStyle: const TextStyle(
                      color: Color.fromRGBO(79, 106, 90, 100),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18.0),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.email,
                      color: Color.fromRGBO(79, 106, 96, 100),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your credentials';
                    }
                    if (value.contains('@')) {
                      if (!value.contains('.') || value.length < 5) {
                        return 'Invalid e-mail format';
                      }
                    } else {
                      if (value.length < 3) {
                        return 'Username too short';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: passwordController,
                  style: const TextStyle(
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                  obscureText: !isPasswordVisible,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(200, 214, 207, 1.0),
                    labelText: 'Password',
                    labelStyle: const TextStyle(
                      color: Color.fromRGBO(79, 106, 96, 100),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18.0),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color.fromRGBO(79, 106, 96, 100),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Color.fromRGBO(79, 106, 96, 100),
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Digit your password';
                    }

                    if (value.length < 6) {
                      return 'Minimun of 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(79, 106, 96, 100),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                    ),
                    onPressed: signUp,
                    child: const Text(
                      'Login',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  children: const [
                    Expanded(
                      child: Divider(
                        color: Color.fromRGBO(79, 106, 96, 100),
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'or',
                        style: TextStyle(
                          color: Color.fromRGBO(79, 106, 96, 100),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Color.fromRGBO(79, 106, 96, 100),
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: _linkFacebook,
                      icon: const Icon(
                        Icons.facebook,
                        color: Color.fromRGBO(79, 106, 96, 100),
                        size: 40,
                      ),
                    ),

                    IconButton(
                      onPressed: _linkApple,
                      icon: const Icon(
                        Icons.apple,
                        color: Color.fromRGBO(79, 106, 96, 100),
                        size: 40,
                      ),
                    ),

                    IconButton(
                      onPressed: _linkGoogle,
                      icon: const Icon(
                        Icons.g_mobiledata_rounded,
                        color: Color.fromRGBO(79, 106, 96, 100),
                        size: 40,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 80),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Dont have an account?',
                      style: TextStyle(
                        color: Color.fromRGBO(79, 106, 96, 100),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUp(),
                          ),
                        );
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color.fromRGBO(79, 106, 96, 1.0),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
