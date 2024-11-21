import 'package:firebase_auth/firebase_auth.dart';
import 'package:shoppingapp/pages/bottom_navigation.dart';
import 'package:shoppingapp/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String email = "", password = "";
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  userLogin() async {
    if (_formKey.currentState!.validate()) {
      try {
        UserCredential userCredential =
            await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        // ignore: use_build_context_synchronously
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const BottomNavigation()));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('No user found for that email.',
                  style: TextStyle(fontSize: 16)),
            ),
          );
        } else if (e.code == 'wrong-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('Wrong password provided for that user.',
                  style: TextStyle(fontSize: 16)),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('Failed to login: ${e.message}',
                  style: const TextStyle(fontSize: 16)),
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            content: Text('An error occurred: $e',
                style: const TextStyle(fontSize: 16)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Couleur d'arrière-plan douce
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 40, left: 20, right: 20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset('assets/images/login1.jpg'),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    'Sign in',
                    style: SupportWidget.categoryTextFieldStyle().copyWith(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2D3436),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    'Please enter the details below to\ncontinue',
                    textAlign: TextAlign.center,
                    style: SupportWidget.lightTextFieldStyle().copyWith(
                      fontSize: 16,
                      color: const Color(0xFF636E72),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildTextField(
                    "Email", "Enter your email", Icons.email, emailController),
                const SizedBox(height: 10),
                _buildTextField("Password", "Enter your password", Icons.lock,
                    passwordController,
                    obscureText: true),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      // Logique pour le mot de passe oublié
                    },
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        email = emailController.text;
                        password = passwordController.text;
                      });
                      userLogin();
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.4),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account?',
                      style: SupportWidget.lightTextFieldStyle().copyWith(
                        fontSize: 16,
                        color: const Color(0xFF636E72),
                      ),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Signup()));
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Méthode pour construire le champ de texte avec icône
  Widget _buildTextField(String label, String hint, IconData icon,
      TextEditingController controller,
      {bool obscureText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: SupportWidget.categoryTextFieldStyle().copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: const Color(0xFFf4f5f9),
            borderRadius: BorderRadius.circular(30),
            border:
                Border.all(color: const Color(0xFFBDC3C7), width: 2), // Bordure
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter your $label';
              }
              return null;
            },
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
              hintStyle: SupportWidget.lightTextFieldStyle().copyWith(
                fontSize: 16,
              ),
              prefixIcon: Icon(icon, color: Colors.grey), // Icône dans le champ
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(
                    color: Colors.green,
                    width: 2), // Couleur de la bordure au focus
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(
                    color: Colors.grey, width: 1), // Bordure normale
              ),
            ),
          ),
        ),
      ],
    );
  }
}
