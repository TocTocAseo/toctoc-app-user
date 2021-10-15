import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class GoogleAuthentication extends StatefulWidget {
  const GoogleAuthentication({Key? key}) : super(key: key);

  @override
  _GoogleAuthenticationState createState() => _GoogleAuthenticationState();
}

class _GoogleAuthenticationState extends State<GoogleAuthentication> {

  GlobalKey<FormState> _userLogin = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Text("Google Auth"),
      ),
    );
  }
}
