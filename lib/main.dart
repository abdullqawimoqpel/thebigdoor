import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/pro_splash_screen.dart';
import 'screens/pro_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الباب الكبير',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.cairoTextTheme(
          Theme.of(context).textTheme,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ProSplashScreen(),
        '/home': (context) => const ProHomeScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}


//import 'package:flutter/material.dart';
//import 'package:thebigdoor/stopwatch.dart';
//void main() => runApp(const StopWatchApp());
//class StopWatchApp extends StatelessWidget {
// const StopWatchApp({super.key});
// @override
// Widget build(BuildContext context) {
//  return const MaterialApp(
//      home: StopWatch(),
//    );
//  }
//}
