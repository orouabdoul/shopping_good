import 'package:random_string/random_string.dart';
import 'package:shoppingapp/pages/bottom_navigation.dart';
import 'package:shoppingapp/pages/login.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  late String name, email, password;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  registration() async {
    if (_formKey.currentState!.validate()) {
      try {
        UserCredential userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.green,
            content:
                Text('Registered successfully', style: TextStyle(fontSize: 16)),
          ),
        );
        String Id = randomAlphaNumeric(10);
        await SharedPrefService.saveUserEmail(emailController.text);
        await SharedPrefService.saveUserId(Id);
        await SharedPrefService.saveUserName(nameController.text);
        await SharedPrefService.saveUserImage(
            "https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png");
        Map<String, String> userInfoMap = {
          "name": nameController.text,
          "email": emailController.text,
          "id": Id,
          "image":
              "https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png",
        };
        await DatabaseService().addUserDetail(userInfoMap, Id);
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const BottomNavigation()));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('The password provided is too weak.',
                  style: TextStyle(fontSize: 16)),
            ),
          );
        } else if (e.code == 'email-already-in-use') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('The account already exists for that email.',
                  style: TextStyle(fontSize: 16)),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text('Failed to register: ${e.message}',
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
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter your $label';
              }
              return null;
            },
            controller: controller,
            obscureText: obscureText,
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
                    'Sign Up',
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
                _buildTextField("Name", "Enter your name", Icons.person_3_sharp,
                    nameController),
                const SizedBox(height: 10),
                _buildTextField(
                    "Email", "Enter your email", Icons.email, emailController),
                const SizedBox(height: 10),
                _buildTextField("Password", "Enter your password", Icons.lock,
                    passwordController,
                    obscureText: true),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        name = nameController.text;
                        email = emailController.text;
                        password = passwordController.text;
                      });
                      registration();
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
                        'SIGN UP',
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
                      'Already have an account?',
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
                                builder: (context) => const Login()));
                      },
                      child: const Text(
                        'Sign in',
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
}
