import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_app_sharedpref/screen/profile_page.dart';
import 'package:intro_app_sharedpref/screen/signuppage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const String KEYLOGIN="login";
  @override
  void initState() {
    super.initState();
   whereToGo(context);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 150),
        child: Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 100,
                backgroundColor: Colors.blueAccent,
                child: Text("Intro",style: GoogleFonts.aBeeZee(color: Colors.white,fontSize: 25,wordSpacing: 2,)),
              )
            ],
          ),
        ),
      ),
    ));
  }
}

void whereToGo(BuildContext context)async {
  var sharedPref=await SharedPreferences.getInstance();
  var isLoggedIn = sharedPref.getBool("KEYLOGIN");
  Future.delayed(Duration(seconds: 3), () {
    if(isLoggedIn!=null){
      if(isLoggedIn){
        Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage()));
      }
    }else{
      Navigator.push(context, MaterialPageRoute(builder: (context) => Signuppage()));
    }
  });
}
