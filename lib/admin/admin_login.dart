import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/admin/home_admin.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  late String username, password;
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String usernameError = "";
  String passwordError = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Couleur d'arrière-plan douce
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Container(
            margin: const EdgeInsets.only(top: 40, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset('assets/images/login1.jpg'),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    'Admin Panel',
                    style: SupportWidget.categoryTextFieldStyle().copyWith(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2D3436),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildTextFieldWithError("Username", "Enter your username",
                    Icons.person_3_sharp, usernameController, usernameError),
                const SizedBox(height: 10),
                _buildTextFieldWithError("Password", "Enter your password",
                    Icons.lock, passwordController, passwordError,
                    obscureText: true),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        username = usernameController.text;
                        password = passwordController.text;
                      });
                      loginAdmin();
                    } else {
                      setState(() {
                        usernameError = usernameController.text.isEmpty
                            ? 'Please enter your Username'
                            : '';
                        passwordError = passwordController.text.isEmpty
                            ? 'Please enter your Password'
                            : '';
                      });
                    }
                  }, // Appel de la méthode d'inscription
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
                        'LOGIN',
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  loginAdmin() {
    FirebaseFirestore.instance.collection("Admin").get().then((snapshot) {
      snapshot.docs.forEach((resultat) {
        if (resultat.data()['username'] != usernameController.text.trim()) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content:
                  Text('Your id is incorrect', style: TextStyle(fontSize: 16)),
            ),
          );
        } else if (resultat.data()['password'] !=
            passwordController.text.trim()) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('Your password is incorrect',
                  style: TextStyle(fontSize: 16)),
            ),
          );
        } else {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => HomeAdmin()));
        }
      });
    });
  }
}

Widget _buildTextFieldWithError(String label, String hint, IconData icon,
    TextEditingController controller, String errorText,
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
      if (errorText.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            errorText,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ),
    ],
  );
}
