import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notes_bloc_firebase_app/firebase_options.dart';
import 'package:notes_bloc_firebase_app/logic/auth/login_controller.dart';
import 'package:notes_bloc_firebase_app/logic/auth/signup_controller.dart';
import 'package:notes_bloc_firebase_app/view/auth/login_screen.dart';
import 'package:notes_bloc_firebase_app/view/auth/signup_screen.dart';
import 'package:notes_bloc_firebase_app/view/home/home_screen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => SignupController()),
    ChangeNotifierProvider(create: (context) => LoginController()),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}
