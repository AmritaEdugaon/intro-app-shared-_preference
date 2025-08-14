import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_app_sharedpref/screen/profile_page.dart';
import 'package:intro_app_sharedpref/screen/signin_page.dart';
import 'package:provider/provider.dart';

import '../authentication/authprovider.dart';
import '../authentication/themeprovider.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {


  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<Authprovider>(context,listen: false);
    var theme=Provider.of<Themeprovider>(context,listen: false);
    var formKey;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "SignUp",
            style: GoogleFonts.aboreto(
              fontSize: 18,
              wordSpacing: 1,
            ),
          ),
          actions: [
            IconButton(onPressed: () {
              theme.toogleTheme();
            }, icon: Icon(theme.isDark?Icons.sunny:Icons.dark_mode)),
          ],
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
                    controller: provider.nameController,
                    decoration: InputDecoration(
                      hintText: "Enter your name",
                      suffixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter your name";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: provider.emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      suffixIcon: Icon(Icons.email),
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
                    controller: provider.numberController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: "Enter your phone number",
                      suffixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter your phone number";
                      }
                      // Allow only digits and ensure it's 10 digits (customize as needed)
                      if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                        return "Please enter a valid 10-digit phone number";
                      }
                      return null; // Input is valid
                    },
                  ),
                  TextFormField(
                    controller: provider.passwordController,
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
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      // style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),),
                        onPressed: () {
                          if(formKey.currentState!.validate()){
                            provider.registerNow();
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfilePage(),));
                          }
                    }, child: Text("Sign Up",style: GoogleFonts.aboreto(wordSpacing: 1,)),
                  ),),
                  Row(
                    children: [
                    Text("Already have an account?",style: GoogleFonts.aboreto(fontSize: 15,color: Colors.black),),
                    TextButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SigninPage(),));
                    }, child: Text("SignIn",style: GoogleFonts.aboreto(wordSpacing: 1,)))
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
