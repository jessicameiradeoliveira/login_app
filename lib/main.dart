import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // Cria a estrutura toda do app (parte fixa)
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  // Cria a estrutura da página de login (parte mutável)
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); // Cria um estado para a página de login
}

class _LoginPageState extends State<LoginPage> {
  // Inputs de email, senha e formulário
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  void login() {
    if (formKey.currentState!.validate()) {
      // Se os dados forem válidos, pega o email e senha
      String email = emailController.text;
      String password = passwordController.text;

      print('Email: $email'); // Imprime no console
      print('Senha: $password');

      ScaffoldMessenger.of(
        // Mensagem que o login foi realizado
        context,
      ).showSnackBar(const SnackBar(content: Text('Login realizado!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Estrutura do conteúdo
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [
              Color.fromARGB(255, 31, 3, 78),
              Color.fromARGB(255, 99, 36, 154),
              Color.fromARGB(255, 162, 99, 220),
            ],
          ),
        ),

        // Ícone de uma pessoa centralizada
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.person,
                  size: 100,
                  color: Color.fromARGB(255, 255, 255, 255),
                ),

                const SizedBox(height: 32), // Espaço

                TextFormField(
                  // Email
                  controller: emailController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    labelStyle: TextStyle(color: Colors.white),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    prefixIcon: Icon(Icons.email, color: Colors.white),
                  ),
                  validator: (value) {
                    // Tratamento
                    if (value == null || value.isEmpty) {
                      return 'Digite seu e-mail';
                    }

                    if (!value.contains('@')) {
                      return 'E-mail inválido';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16), // Espaço

                TextFormField(
                  // Senha
                  controller: passwordController,
                  style: const TextStyle(color: Colors.white),
                  obscureText: !isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    labelStyle: const TextStyle(color: Colors.white),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    // Tratamento
                    if (value == null || value.isEmpty) {
                      return 'Digite sua senha';
                    }

                    if (value.length < 6) {
                      return 'Mínimo de 6 caracteres';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24), // Espaço

                SizedBox(
                  // Botão de entrar
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: login,
                    child: const Text('Entrar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
