import 'package:elite_project_flutter/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        primaryColor: Color(0xFFFFFFFF),

        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFFFFFFF),
          brightness: Brightness.light,
        ).copyWith(
          primary: Color(0xFF0A40D5),
          secondary: Colors.amber,
        ),

        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Color(0xFFFFFFFF),
          selectionColor: Colors.blue[100],
          selectionHandleColor: Color(0xFFFFFFFF),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFFFFFFF),
          labelStyle: TextStyle(color: Colors.blue),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color(0xFFFFFFFF),
              width: 2,
            ),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.blueGrey,
              width: 1,
            ),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),

        // Default ElevatedButton styling
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFFFFFFF),
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: SignInScreen(),
    )
    ;
  }
}
