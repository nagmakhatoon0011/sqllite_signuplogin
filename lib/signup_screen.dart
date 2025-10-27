import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_signuplogin/provider_class.dart';
import 'login_screen.dart';
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    var provider= Provider.of<ProviderClass>(context);

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF89C1DD), Color(0xFF2E45D5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
          child: Form(
            key: provider.forkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 40),

                TextFormField(
                  controller: provider.nameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.account_box,color: Colors.black,),
                    hintText: "Enter your name",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your Name";
                    }
                  },
                ),
                SizedBox(height: 30),

                TextFormField(
                  controller: provider.emailController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email,color: Colors.black,),
                    hintText: "Enter your email",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18),

                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your email";
                    }
                    else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)){
                      return "Please Enter Valid Email";
                    }
                    else{
                      return null;
                    }
                  },
                ),
                SizedBox(height: 30),

                TextFormField(
                  controller: provider.passwordController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock,color: Colors.black,),
                    hintText: "Enter your password",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  validator: (value) {
                    if(value!.isEmpty){
                      return "Please Enter Your password";
                    }
                  },
                ),
                SizedBox(height: 30),


                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Signing Up...")),
                      );
                      provider.addNewUser(context);
                    },
                    child:  Text(
                      "Create Account",
                      style: TextStyle(
                        color: Color(0xFF6D0EB5),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Already have an account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                      },
                      child:  Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


