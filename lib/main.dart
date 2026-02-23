import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement_2026/models/product.dart';
import 'package:statemanagement_2026/screens/listing.dart';

void main() {
  runApp(ShoppingApp());
}

class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Products(),
      child: MaterialApp(home: ProductListing()),
    );
  }
}
