import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/components/my_button.dart';
import 'package:project/components/my_textfield.dart';


class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  //sign user in method
  void signUserIn() async {
    //show loading circle
    // showDialog(
    //     context: context,
    //     builder: (context) {
    //       return const Center(
    //         child: CircularProgressIndicator(),
    //       );
    //     });

    //try sign in
    try {
  await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: emailController.text,
    password: passwordController.text,
  );
  
} on FirebaseAuthException catch (e) {

  //wrong email
  if (e.code == 'user-not-found') {
    //show error to user
    wrongEmailMessage();
  }
  //wrong password
  else if (e.code == 'wrong-password') {
    //show error to password
    wrongPasswordMessage();
  } else {
    // Handle other FirebaseAuthExceptions here if needed
  }
}


    //pop the loading circle
    
  }

  //wrong email popup
  void wrongEmailMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return const AlertDialog(
          title: Text('Incorrext Email'),
        );
      },
    );
  }

  //wrong password popup
  void wrongPasswordMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return const AlertDialog(
          title: Text('Incorrext Password'),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[300],
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 50,
                ),

                //logo
                const Icon(
                  Icons.lock,
                  size: 200,
                ),
                const SizedBox(
                  height: 50,
                ),

                Text(
                  'Log In Please!!!',
                  style: TextStyle(color: Colors.grey[700],fontSize: 30),
                  
                ),

                const SizedBox(
                  height: 25,
                ),

                //user
                MytextField(
                  controller: emailController,
                  hintText: 'Email',
                  obscureText: false,
                ),

                const SizedBox(
                  height: 20,
                ),

                //pass
                MytextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),

                const SizedBox(
                  height: 15,
                ),
                // //forgot pass
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 25.0),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.end,
                //     children: [
                //       Text(
                //         'Forgot Password?',
                //         style: TextStyle(color: Colors.grey[600]),
                //       ),
                //     ],
                //   ),
                // ),
                const SizedBox(
                  height: 25,
                ),
                //button
                MyButton(
                  onTap: signUserIn,
                ),
                const SizedBox(
                  height: 50,
                ),

                //or
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 25.0),
                //   child: Row(
                //     children: [
                //       Expanded(
                //         child: Divider(
                //           thickness: 0.5,
                //           color: Colors.grey[400],
                //         ),
                //       ),
                //       Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 25.0),
                //         child: Text(
                //           'Or continue with',
                //           style: TextStyle(color: Colors.grey[700]),
                //         ),
                //       ),
                //       Expanded(
                //         child: Divider(
                //           thickness: 0.5,
                //           color: Colors.grey[400],
                //         ),
                //       ),
                //     ],
                //   ),
                // ),

                const SizedBox(
                  height: 50,
                ),

                //other sign button
                // const Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     //Google button
                //     SquareTile(
                //       onTap: () => AuthService().signInWithGoogle(),
                //       imagePath: 'assets/images/cat3.png'),

                //     SizedBox(
                //       width: 25,
                //     ),

                //     //02 button
                //     SquareTile(
                //       onTap: () {},
                //       imagePath: 'assets/images/cat4.jpg',
                //       ),
                //   ],
                // ),
                const SizedBox(
                  height: 50,
                ),

                // //not a member?
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Text(
                //       'Not a member',
                //       style: TextStyle(color: Colors.grey[700]),
                //     ),
                //     const SizedBox(
                //       width: 4,
                //     ),
                //     const Text(
                //       'Register now',
                //       style: TextStyle(
                //         color: Colors.blue,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     )
                //   ],
                // )
              ],
            ),
          ),
        ));
  }
}
