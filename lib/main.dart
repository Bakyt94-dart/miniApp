import 'package:flutter/material.dart';
import 'package:flutter_appp/home/home_page.dart';
import 'package:flutter_appp/home/onboarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';


// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  
  final prefs = await SharedPreferences.getInstance();
  
  
  final bool isSeen = prefs.getBool('onboarding_seen') ?? false;

  runApp(MyApp(isSeen: isSeen));
}

class MyApp extends StatelessWidget {
  final bool isSeen;

  const MyApp({super.key, required this.isSeen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      
      home: isSeen 
          ? const MyHomePage(title: 'Мои задачи') 
          : const OnboardingPage(),
    );
  }
}