import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/arisan_provider.dart';
import 'screens/home_screen.dart';

void main() { runApp(const MyApp()); }

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ArisanProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ArisanKu',
        theme: ThemeData(primarySwatch: Colors.pink, useMaterial3: true),
        home: const HomeScreen(),
      ),
    );
  }
}