import 'package:flutter/material.dart';
import 'package:mysupplierratingsystem/supplier_rating_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supplier Rating System',
      theme: ThemeData(primarySwatch: Colors.blue),
     // home: const SupplierRatingScreen(),
      home: const SupplierListScreen(),
    );
  }
}
