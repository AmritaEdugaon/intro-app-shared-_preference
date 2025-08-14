import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_app_sharedpref/screen/profile_page.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../authentication/authprovider.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<Authprovider>(context);
    var formKey;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text(
            "SignIn",
            style: GoogleFonts.aboreto(
              fontSize: 18,
              color: Colors.white,
              wordSpacing: 1,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 10,
                children: [
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      suffixIcon: Icon(Icons.email, color: Colors.blueAccent),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter your email";
                      }
                      // Optional: Basic email pattern check
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return "Please enter a valid email address";
                      }
                      return null; // All good!
                    },
                  ),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true, // hides input
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                      suffixIcon: Icon(Icons.lock, color: Colors.redAccent),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter your password";
                      }
                      // Password must be at least 6 characters long, contain letters and numbers
                      if (value.length < 6) {
                        return "Password must be at least 6 characters long";
                      }
                      if (!RegExp(
                        r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$',
                      ).hasMatch(value)) {
                        return "Include letters and numbers in your password";
                      }
                      return null; // Valid input
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 100,top: 5),
                    child: TextButton(onPressed: () {

                    }, child: Text("Forget Password",style: GoogleFonts.aboreto(fontSize: 15,color: Colors.blueAccent,),)),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),),
                      onPressed: () async {
                        //if successfully logged in (Creds are correct)
                        // var sharedPref=SharedPreferences.getInstance();
                        // sharedPref.setBool("KEYLOGIN", true);
                        var status= await provider.logInNow();
                        if(status){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfilePage(),));
                        }
                        else{
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Credentials")));
                        }
                      }, child: Text("Sign In",style: GoogleFonts.aboreto(fontSize: 18,color: Colors.white,wordSpacing: 1,)),
                    ),),
                  Row(
                    children: [
                      Text("Don't have an account?",style: GoogleFonts.aboreto(fontSize: 15,color: Colors.black),),
                      TextButton(onPressed: (){}, child: Text("SignUp",style: GoogleFonts.aboreto(fontSize: 15,color: Colors.blueAccent,wordSpacing: 1,)))
                    ],)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
