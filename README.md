# good_frequency_ui

### À corriger en priorité


- Les boutons Google, connexion et création de compte ne font encore aucune action : `login_page.dart`, `login_page.dart`, `sign_page.dart`, `sign_page.dart`.
- Aucun champ n’utilise de contrôleur ni de validation. Il manque notamment la validation email, la longueur minimale du mot de passe et les messages d’erreur.




### Améliorations responsive



### Améliorations techniques

- Le fichier `README.md` contient encore un exemple de projet complètement différent.
- Supabase est déclaré dans `pubspec.yaml`, mais aucune authentification réelle n’est encore implémentée.
- Plusieurs boutons sociaux ne doivent pas rester actifs visuellement tant qu’ils ne sont pas fonctionnels.

La priorité serait : validation des formulaires → contrôleurs → connexion/inscription Supabase → corrections responsive, puis remplacement du test.

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
//  MAIN----------------------------------------------------------------
import 'package:flutter/material.dart';
import 'pages/signup_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Create Account',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const SignupPage(),
    );
  }
}

//sign----------------------------------------------

import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFCEDCE9),
      body: Stack(
        children: [
          // Fond décoratif
          const Positioned.fill(
            child: CustomPaint(
              painter: BackgroundPainter(),
            ),
          ),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 460,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 35),

                            // En-tête orange
                            _buildHeader(),

                            // Formulaire blanc
                            Transform.translate(
                              offset: const Offset(0, -80),
                              child: _buildForm(),
                            ),

                            const SizedBox(height: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      height: 285,
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEC775B),
            Color(0xFFE76A4B),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(42),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -75,
            top: 70,
            child: _circle(
              168,
              const Color(0xFFD7C66B),
            ),
          ),

          Positioned(
            right: -70,
            bottom: -35,
            child: _circle(
              190,
              const Color(0xFF70C9A6),
            ),
          ),

          const Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: 65),
              child: Text(
                'Create an\naccount',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.w800,
                  height: 1.12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  // FORMULAIRE
  Widget _buildForm() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 62, 28, 35),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(48),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Google
            _googleButton(),

            const SizedBox(height: 24),

            const Text(
              'or',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            // Prénom et nom
            Row(
              children: [
                Expanded(
                  child: _inputField(
                    'First Name',
                    firstNameController,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: _inputField(
                    'Last Name',
                    lastNameController,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Email
            _inputField(
              'Email',
              emailController,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 12),

            // Password
            _inputField(
              'Password',
              passwordController,
              obscureText: obscurePassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: Colors.grey,
                  size: 20,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Bouton inscription
            SizedBox(
              width: double.infinity,
              height: 68,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Formulaire valide !'),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                child: const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Conditions
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  height: 1.6,
                ),
                children: [
                  TextSpan(
                    text: 'Signing up for a Webflow account means you '
                        'agree to the ',
                  ),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Terms of Service.',
                    style: TextStyle(
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Connexion
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                const Text(
                  'Have an account? ',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.black,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigation vers LoginPage
                  },
                  child: const Text(
                    'Log in here',
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // BOUTON GOOGLE
  Widget _googleButton() {
    return Container(
      height: 64,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFDDDDDD),
        ),
        borderRadius: BorderRadius.circular(40),
      ),
      child: TextButton(
        onPressed: () {
          // Ajouter Google Sign-In plus tard
        },
        style: TextButton.styleFrom(
          foregroundColor: Colors.black87,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'G',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4285F4),
              ),
            ),
            const SizedBox(width: 14),
            const Text(
              'Sign in with Google',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CHAMPS DE SAISIE
  Widget _inputField(
    String hint,
    TextEditingController controller, {
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
  }) {
    return SizedBox(
      height: 64,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Required';
          }
          if (hint == 'Email' &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                  .hasMatch(value.trim())) {
            return 'Invalid email';
          }
          if (hint == 'Password' && value.length < 6) {
            return 'Minimum 6 characters';
          }
          return null;
        },
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF929292),
            fontSize: 16,
          ),
          filled: true,
          fillColor: const Color(0xFFF3F3F3),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 26,
            vertical: 20,
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: const BorderSide(
              color: Colors.black26,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: const BorderSide(
              color: Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}

// FOND DECORATIF
class BackgroundPainter extends CustomPainter {
  const BackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Grand cercle gauche
    paint.color = const Color(0xFFDDE7EF);
    canvas.drawCircle(
      Offset(-size.width * 0.15, size.height * 0.45),
      size.width * 0.32,
      paint,
    );

    // Forme géométrique supérieure droite
    paint.color = const Color(0xFFC2D4E4);
    final path = Path()
      ..moveTo(size.width * 0.68, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.35)
      ..close();

    canvas.drawPath(path, paint);

    // Forme inférieure
    paint.color = const Color(0xFFD9E4ED);
    final bottomPath = Path()
      ..moveTo(0, size.height * 0.72)
      ..lineTo(size.width * 0.4, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(bottomPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
////////////////////
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );

  runApp(const MyApp());
}