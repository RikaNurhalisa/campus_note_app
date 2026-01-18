import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'splash_screen.dart'; // panggil splash screen

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://gizzxukavuhwpbfvffav.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imdpenp4dWthdnVod3BiZnZmZmF2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg0ODIxNTgsImV4cCI6MjA4NDA1ODE1OH0.YvmSL-O49kN8cdAd-f4MBjZDMLNb-oF5serED20DkHQ',
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusNoteApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // mulai dari splash screen
    );
  }
}
