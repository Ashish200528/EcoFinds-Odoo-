// main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/login_page.dart';
import 'services/auth_service.dart';
import 'services/product_service.dart';

void main() {
  runApp(
    // We wrap our app in a MultiProvider to make our services accessible
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => ProductService()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoFinds',
      theme: ThemeData(primarySwatch: Colors.teal),
      // The initial route is the login page as per the wireframe
      home: LoginPage(),
    );
  }
}
