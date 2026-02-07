import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/firebase_options.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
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
        appBar:AppBar(title: const Text("Register"),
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
                    userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
                  } on FirebaseAuthException catch (e) {
                    print(e);
                  }
                
                  print(userCredential);
                }, 
                child: const Text("Register")),
                TextButton(onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil('/login/', (route) => (false));
                }
                , child: Text("Já registrado?"))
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