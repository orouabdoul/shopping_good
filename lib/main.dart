import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shoppingapp/admin/admin_login.dart';
import 'package:shoppingapp/admin/home_admin.dart';
import 'package:shoppingapp/pages/login.dart';
import 'package:shoppingapp/pages/signup.dart';
import 'package:shoppingapp/services/constant.dart';

void main() async {
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = publishablekey;
  // Initialize Firebase
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyA5u3zBK7VvbBETKTdEV01j5ODUfHBoWmU",
        authDomain: "shoppingapp-aa148.firebaseapp.com",
        projectId: "shoppingapp-aa148",
        storageBucket: "shoppingapp-aa148.appspot.com",
        messagingSenderId: "900947558729",
        appId: "1:900947558729:web:eadb30935dcce07a425a98",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const Login());
  }
}
