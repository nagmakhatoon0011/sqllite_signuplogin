import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite_signuplogin/signup_screen.dart';
import 'dbhelper_class.dart';
import 'home_screen.dart';

class ProviderClass with ChangeNotifier{
  var nameController= TextEditingController();
  var emailController= TextEditingController();
  var passwordController= TextEditingController();
  var forkey= GlobalKey<FormState>();
  var name="";
  var email="";

  //saveData/SignUp
  Future<void> addNewUser(BuildContext context)async{
    if(forkey.currentState!.validate()){
      var data={
        "name":nameController.text.toString(),
        "email":emailController.text.toString(),
        "password":passwordController.text.toString(),
      };
      var result=await DbHelper.insertData(data);
      if(result!=null){
        var pref=await SharedPreferences.getInstance();
        pref.setBool("isLogin", true);
        pref.setString("name", nameController.text.toString());
        pref.setString("email", emailController.text.toString());
        pref.setString("password", passwordController.text.toString());
      }
      name=nameController.text.toString();
      email=emailController.text.toString();

      nameController.clear();
      emailController.clear();
      passwordController.clear();

      notifyListeners();
      Navigator.pushReplacement(context, MaterialPageRoute(builder:  (context) => HomeScreen(),));
    }
  }
  matchUser(BuildContext context)async{
    if(forkey.currentState!.validate()){
      var result= await DbHelper.matchData(emailController.text.toString(),passwordController.text.toString());
      if(result!=null){
        var user=result[0];
        name=user["name"].toString();
        email=user["email"].toString();

        var pref=await SharedPreferences.getInstance();
        pref.setBool("isLogin", true);
        pref.setString("name", nameController.text.toString());
        pref.setString("email", emailController.text.toString());
        pref.setString("password", passwordController.text.toString());

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid user")));
      }
    }
  }

  //login
  void whereToGo(BuildContext context)async {
    var pref=await SharedPreferences.getInstance();
    var loginStatus= pref.get("isLogin")??false;
    Timer(const Duration(seconds: 3), () {
      if(loginStatus==true){
        Navigator.pushReplacement(context, MaterialPageRoute(builder:  (context) => HomeScreen(),));
      }
      else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
      }
      notifyListeners();
    });
  }

  //logout
  logOut(BuildContext context)async{
    var pref=await SharedPreferences.getInstance();
    pref.setBool("isLogin", false);
    Navigator.pushReplacement(context,  MaterialPageRoute(builder: (context) => SignUpScreen(),));
    notifyListeners();
  }
}

