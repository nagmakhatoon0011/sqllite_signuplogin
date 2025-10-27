import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_signuplogin/provider_class.dart';
import 'package:sqlite_signuplogin/splace_screen.dart';
void main() {
  runApp(
    MultiProvider(
      providers:[
        ChangeNotifierProvider(create: (context) => ProviderClass()),
      ],
      child:MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashScreen(),
    );
  }
}
