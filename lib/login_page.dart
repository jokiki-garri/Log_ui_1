import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:good_frequency_ui/sign_page.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              height: 240,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/another good frequency for app.png',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              padding: EdgeInsets.only(bottom: 80),
              child: Center(
                child: Text(
                  "Log in to your\n      account",
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            //2 avec the white background
            Positioned(
              top: 160,
              left: 0,
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 45),
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(),
                          onPressed: () {},
                          icon: Image.asset(
                            'assets/images/google.png',
                            width: 25,
                            height: 45,
                          ),
                          label: Text(
                            "Login With Google",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "or",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      SizedBox(height: 15),
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                style: GoogleFonts.inter(fontSize: 14),
                                decoration: InputDecoration(
                                  hintText: 'Email',

                                  filled: true,
                                  fillColor: const Color(0xFFF5F5F5),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: TextField(
                                obscureText: !_isVisible,
                                style: GoogleFonts.inter(fontSize: 14),
                                decoration: InputDecoration(
                                  hintText: 'Password',
                                  filled: true,

                                  fillColor: const Color(0xFFF5F5F5),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      bottomLeft: Radius.circular(30),
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                readOnly: true,
                                decoration: InputDecoration(
                                  suffixIcon: Center(
                                    child: IconButton(
                                      tooltip: _isVisible
                                          ? 'Masquer le mot de passe'
                                          : 'Afficher le mot de passe',
                                      icon: Icon(
                                        _isVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off_outlined,
                                      ),

                                      onPressed: () {
                                        setState(() {
                                          _isVisible = !_isVisible;
                                        });
                                      },
                                    ),
                                  ),

                                  filled: true,
                                  fillColor: const Color(0xFFF5F5F5),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(30),
                                      bottomRight: Radius.circular(30),
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0.1,
                            backgroundColor: Colors.black87,
                            padding: EdgeInsets.only(top: 20, bottom: 22),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Log in",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.black,
                          ),
                          children: [
                            const TextSpan(
                              text: '''  Signing up for a Jokiki account means you\nagree to the ''',
                            ),
                            TextSpan(
                              text: "Privacy Policy",
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Bouton cliqué !"),
                                    ),
                                  );
                                },
                            ),

                            TextSpan(
                              text: " and ",
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            TextSpan(
                              text: "Terms of Service",
                              style: GoogleFonts.inter(),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Bouton cliqué !"),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            const TextSpan(
                              text: '''  Not registered yet? ? ''',
                            ),
                            TextSpan(
                              text: "Sign Up Here",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.bold,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacement(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder: (
                                        context,
                                        animation,
                                        secondaryAnimation,
                                      ) => const SignPage(),
                                      transitionDuration: const Duration(
                                        milliseconds: 350,
                                      ),
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) {
                                            final tween =
                                                Tween(
                                                  begin: const Offset(1.0, 0.0),
                                                  end: Offset.zero,
                                                ).chain(
                                                  CurveTween(
                                                    curve: Curves.easeInOut,
                                                  ),
                                                );

                                            return SlideTransition(
                                              position: animation.drive(tween),
                                              child: child,
                                            );
                                          },
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
