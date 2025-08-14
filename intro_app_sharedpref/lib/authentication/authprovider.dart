import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authprovider with ChangeNotifier{
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var numberController = TextEditingController();
  var email;
  var password;

  Future<bool>logInStatus()async{
    var sharedPref =await SharedPreferences.getInstance();
    var status =sharedPref.getBool("KEYLOGIN");
    return status??false;
  }
  Future<bool>logInNow()async{
    var sharedpref=await SharedPreferences.getInstance();
    email=sharedpref.getString("name_key");
    password=sharedpref.getString("password_key");
    if(email==emailController.text.toString() && password==passwordController.text.toString()){
      sharedpref.setBool("KEYLOGIN", true);
      return true;

    }
    else{
      return false;

    }
  }
  getProfile()async{
    var sharedPref=await SharedPreferences.getInstance();
    email =sharedPref.getString("name_key")??"";
    password=sharedPref.getString("password_key")??"";
    notifyListeners();
  }
  registerNow()async{
    var sharedPref=await SharedPreferences.getInstance();
    sharedPref.setString("name_key", nameController.text.toString());
    sharedPref.setString("email_key", emailController.text.toString());
    sharedPref.setString("password_key", passwordController.text.toString());
  }
}