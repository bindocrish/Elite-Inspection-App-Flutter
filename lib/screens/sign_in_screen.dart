import 'dart:ui';
import 'package:flutter/material.dart';

import 'navigator_screen/navigation_bar_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _usernameController = TextEditingController(),
   _passwordController = TextEditingController();
  bool _obscureText = true;
  final _formKey = GlobalKey<FormState>();
  void _togglePasswordView() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/images/png/login_engineer.png",
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 10.0,
                    sigmaY: 10.0,
                  ),
                  child: Container(
                    height: 800,
                    width: 500,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3), // semi-transparent overlay
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 40,bottom: 10,left: 80,right: 80),
                      child: Column(
                        children: [
                          Image.asset("assets/images/png/elite_logo.png"),
                          SizedBox(height: 40),
                          Text(
                            'Glad to have you back ! ',
                            style: TextStyle(
                              fontSize: 25,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Login into your account',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 50),
                          buildTextField(
                            controller: _usernameController,
                            icon: Icons.phone,
                            name: "Mobile number or Username",
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter username';
                              } else if (value.length < 8) {
                                return 'User must be at least 8 characters';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 30),
                          buildTextField(
                            controller: _passwordController,
                            icon: Icons.lock_clock_outlined,
                            name: "Password",
                            passwordHide: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter password';
                              } else if (value.length < 8) {
                                return 'Password must be at least 8 characters';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Forgot Password ?",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          SizedBox(height: 20),

                          SizedBox(
                            width: 200,
                            child: ElevatedButton(
                              onPressed: () {
                                // if(_formKey.currentState!.validate()){
                                //   Navigator.pushReplacement(
                                //     context,
                                //     MaterialPageRoute(builder: (context) => ZoomBarNavigatorScreen()),
                                //   );
                                // }

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => ZoomBarNavigatorScreen()),
                                );

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white, // Background color
                                foregroundColor: Colors.white30, // Text and icon color (optional)
                                side: BorderSide(
                                  color: Colors.white30, // Border color
                                  width: 1,            // Border width
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12), // Rounded corners
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12), // Optional padding
                              ),
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget buildTextField({
    TextEditingController? controller,
    String? name,
    String? hint,
    IconData? icon,
    FormFieldValidator<String>? validator,
    bool? passwordHide = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: passwordHide! ? _obscureText : false,
      decoration: InputDecoration(
        filled: true,
        prefixIcon: icon != null
            ? Icon(
          icon,
          color: Colors.white,size: 20,
        )
            : null,
        suffixIcon:
        passwordHide
            ? IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off : Icons.visibility,
            size: 15,color: Colors.white,
          ),
          onPressed: _togglePasswordView,
        )
            : SizedBox(),
        fillColor: Colors.white.withValues(alpha: 0.4),
        labelStyle: TextStyle(color: Colors.white),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(width: 1, color: Colors.white
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(width: 1, color: Colors.white),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
        labelText: name,
      ),
      validator: validator,
    );
  }
}
