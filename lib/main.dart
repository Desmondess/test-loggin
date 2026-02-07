import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/Views/LoginView.dart';
import 'package:flutter_application_1/Views/RegisterView.dart';
import 'package:flutter_application_1/Views/VerifyEmailView.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
      routes: {
        "/login/": (context) => const LoginView(),
        "/register/": (context) => const RegisterView(),
      },
    ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:AppBar(title: const Text("Login"),
        backgroundColor: Color.fromARGB(255, 0, 100, 255),
      ),

      body: FutureBuilder(
        future: Firebase.initializeApp(
                  options: DefaultFirebaseOptions.currentPlatform,
                ),
        builder: (context, asyncSnapshot) {
          switch(asyncSnapshot.connectionState){
            case ConnectionState.done:
              print(FirebaseAuth.instance.currentUser);
              final user = FirebaseAuth.instance.currentUser;
              //final verified = user?.emailVerified ?? false;
              if(user != null){
                if(user.emailVerified)
                  return const Text("Loged In");
                else
                  return VerifyEmailView();
                  }
              else
                return LoginView();
                default:
              return const Text("Loading...");
          }
        }
      ),

    );
  }
}