import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/firebase_options.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController _email;
  late final TextEditingController _password;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _email = TextEditingController();
    _password = TextEditingController();

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _email.dispose();
    _password.dispose();
  }
  
  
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
              // TODO: Handle this case.
                return Column(
              children: [
                TextField(
                  controller: _email,
                  decoration: InputDecoration(hintText: "Email ex: JonhDoe@mail.com"),
                  autocorrect: false,
                  keyboardType: TextInputType.emailAddress,
                ),
                TextField(
                  controller: _password,
                  decoration: InputDecoration(hintText: "Password"),
                  obscureText: true,
                  autocorrect: false,
                ),
                TextButton(onPressed: () async {
                  /*await Firebase.initializeApp(
                    options: DefaultFirebaseOptions.currentPlatform,
                  );*/
                  
                  final email = _email.text;
                  final password = _password.text;
                  UserCredential? userCredential;
                  try {
                    userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
                  } on FirebaseAuthException catch (e) {
                    print(e.code);
                    print(e.runtimeType);
                  }
                
                  print(userCredential);
                }, 
                child: const Text("Login")),
                TextButton(onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil('/register/', (route) => (false));
                }
                , child: Text("Não registrado?"))
              ],
            );
            default:
              return const Text("Loading...");
          }
        }
      ),

    );
  }
}