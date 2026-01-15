import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:dit_3b_flutter/screens/shop_screen.dart';
import 'package:flutter/material.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  // Login Function
  void login() {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ShopScreen()));


    // const snackBar = SnackBar(
    //               /// need to set following properties for best effect of awesome_snackbar_content
    //               elevation: 0,
    //               behavior: SnackBarBehavior.floating,
    //               backgroundColor: Colors.transparent,
    //               content: AwesomeSnackbarContent(
    //                 title: 'On Snap!',
    //                 message:
    //                     'This is an example error message that will be shown in the body of snackbar!',

    //                 /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
    //                 contentType: ContentType.success,
    //               ),
    //             );

    //             ScaffoldMessenger.of(context)
    //               ..hideCurrentSnackBar()
    //               ..showSnackBar(snackBar);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Logo
            Image.network("https://sneakerdoodle.co/wp-content/uploads/2023/05/image.png"),
        
            const SizedBox(height: 30),
        
            //Welcome Message
            Text("Welcome Back! Please Sign in."),
            const SizedBox(height: 30),
        
            //Username Textfield
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            //Password TextField
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(width: double.infinity,
            ),
            //Sign In Button
            ElevatedButton(onPressed: login, child: Text("Sign In"),),
        
          ],
        ),
      ),
    );
  }
}