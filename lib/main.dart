import 'package:bazar_booksmobileapp/screens/auth/sign_in_screen.dart';
import 'package:bazar_booksmobileapp/screens/home/home_screen.dart';
import 'package:bazar_booksmobileapp/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://oizqpvzvnyqovmdokzfb.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9penFwdnp2bnlxb3ZtZG9remZiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgxMTY4OTcsImV4cCI6MjA3MzY5Mjg5N30.6Pwjq17TFKcFuaBOu86Jh3bUhtwUXVBtRwj8YpG_45Q',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bazar Books',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const SplashScreen(),
      routes: {
        '/signIn': (context) => const SignInScreen(),
        '/homeScreen': (context) => const HomeScreen(),
      },
    );
  }
}
