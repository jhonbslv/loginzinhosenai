import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:loginzinhosenai/pages/login_page.dart';
void main(){
  runApp(DevicePreview(builder: (context) => App()));
}

class App extends StatelessWidget {
const App({super.key});
  @override

  Widget build (BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    ); //MaterialApp
  }
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override

  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Olá App"),),
    );
  }
}