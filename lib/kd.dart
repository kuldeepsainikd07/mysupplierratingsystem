import 'package:flutter/material.dart';

class YourClassName extends StatefulWidget {
  const YourClassName({super.key});

  @override
  State<YourClassName> createState() => _YourClassNameState();
}

class _YourClassNameState extends State<YourClassName> {
  @override

  
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Text('Hello Flutter'),
        ),
      ),
    );
  }
}
