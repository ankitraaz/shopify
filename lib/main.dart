import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:shopify/pages/homepage.dart';
import 'package:shopify/pages/login_page.dart';
import 'package:shopify/pages/signup_page.dart';

import 'provider/nav_provider.dart';
import 'provider/theme_provider.dart';
import 'provider/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // ✅ Firebase init

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopify Demo',
      themeMode: themeProvider.currentTheme, // ✅ auto dark/light mode
      theme: ThemeData(primarySwatch: Colors.blue),
      darkTheme: ThemeData.dark(),
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          // ✅ If logged in -> Homepage, else -> Login
          if (auth.user != null) {
            return const Homepage();
          } else {
            return LoginPage();
          }
        },
      ),
      routes: {
        '/login': (_) => LoginPage(),
        '/signup': (_) => SignupPage(),
        '/home': (_) => const Homepage(),
      },
    );
  }
}
