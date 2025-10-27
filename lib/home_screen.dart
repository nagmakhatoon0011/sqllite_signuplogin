import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_signuplogin/provider_class.dart';
import 'login_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderClass>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Home Page")),
        actions: [
          PopupMenuButton(itemBuilder: (context) => [
            PopupMenuItem(child: TextButton(onPressed: () {
              showDialog(context: context, builder: (context) {
                return AlertDialog(
                    title: Text("Are You Sure To Logout?"),
                    actions: [
                      TextButton(onPressed: () {
                        provider.logOut(context);

                      }, child: Text("Yes")),
                      TextButton(onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                      }, child: Text("No"),)]
                );
              },);
            }, child: Icon(Icons.logout,color: Colors.red,)))
          ],)
        ],
      ),
      body:Column(
        children: [
          Card(child: ListTile(
            title: Text("Name:${provider.name}"),
            subtitle: Text("Email:${provider.email}"),
          ),
          ),
        ],
      ),
    ));
  }
}
