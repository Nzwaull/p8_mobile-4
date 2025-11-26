import 'package:flutter/material.dart';
import 'package:pertemuan8/homepage.dart';
import 'package:pertemuan8/themeprovider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, temaprovider, child) {
        return MaterialApp(
          title: 'Demo Shared Preferences',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
           themeMode: temaprovider.tema,
           debugShowCheckedModeBanner: false,
           home: Homepage(),
        );
      },
    );
  }
}
