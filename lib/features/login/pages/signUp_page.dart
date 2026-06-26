import 'package:flutter/material.dart';
import 'package:login_app/features/login/pages/login_page.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController userController = TextEditingController();

  final TextEditingController passwordConfirmController =
      TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  void signUp() {
    if (formKey.currentState!.validate()) {
      String email = emailController.text;
      String password = passwordController.text;
      String user = userController.text;
      String passwordConfirm = passwordConfirmController.text;

      print('Email: $email');
      print('Senha: $password');
      print('Confirmação de senha: $passwordConfirm');
      print('Usuário: $user');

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

  @override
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
              top: 100,
              left: 40,
              right: 40,
              bottom: 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(Icons.person_outline, size: 70, color: Color.fromRGBO(79, 106, 96, 100)),

                const SizedBox(height: 5),

                Text(
                  'Sign Up',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: emailController,
                  style: const TextStyle(
                    color: Color.fromRGBO(79, 106, 90, 100),
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(200, 214, 207, 100),
                    labelText: 'E-mail',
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
                      return 'Digit your e-mail';
                    }

                    if (!value.contains('@')) {
                      return 'Invalid e-mail';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: userController,
                  style: const TextStyle(
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(200, 214, 207, 100),
                    labelText: 'Username',
                    labelStyle: const TextStyle(
                      color: Color.fromRGBO(79, 106, 96, 100),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18.0),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(
                      Icons.person_outline,
                      color: Color.fromRGBO(79, 106, 96, 100),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Digit your username';
                    }
                    if (value.length < 6) {
                      return 'Minimun of 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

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

                const SizedBox(height: 15),

                TextFormField(
                  controller: passwordConfirmController,
                  style: const TextStyle(
                    color: Color.fromRGBO(79, 106, 96, 100),
                  ),
                  obscureText: !isPasswordVisible,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(200, 214, 207, 100),
                    labelText: 'Confirm your password',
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

                    if (value != passwordController.text) {
                      return 'Your password is incorrect';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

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
                      'Sign up',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Poppins'),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Row(
                  children: const [
                    Expanded(child: Divider(color: Color.fromRGBO(79, 106, 96, 100), thickness: 1)),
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
                    Expanded(child: Divider(color: Color.fromRGBO(79, 106, 96, 100), thickness: 1)),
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

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: TextStyle(color: Color.fromRGBO(79, 106, 96, 100), fontSize: 15),
                    ),

                    const SizedBox(width: 6),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Login(),
                          ),
                        );
                      },

                      child: const Text(
                        'Login',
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