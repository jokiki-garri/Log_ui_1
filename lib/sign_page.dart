import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:good_frequency_ui/login_page.dart';

// Page d'inscription contenant son interface et sa logique d'affichage.
class SignPage extends StatefulWidget {
  // Widget sans état mutable : il crée l'état associé _SignPageState.
  const SignPage({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends State<SignPage> {
  // Contrôle l'affichage du mot de passe dans le champ associé.
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    // Scaffold fournit la structure de base de la page (fond, corps, etc.).
    return Scaffold(
      resizeToAvoidBottomInset: true,
      // SizedBox.expand force le corps à occuper tout l'écran disponible.
      body: SizedBox.expand(
        // Stack superpose l'en-tête image et le panneau blanc du formulaire.
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // En-tête image avec le titre de la page.
            // Container compose l'arrière-plan grâce à BoxDecoration.
            Container(
              width: double.infinity,
              height: 240,
              decoration: BoxDecoration(
                // DecorationImage charge et adapte l'image de fond.
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/another good frequency for app.png',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              padding: EdgeInsets.only(bottom: 80),
              // Center place le titre au milieu de l'en-tête.
              child: Center(
                // Text affiche le titre sur deux lignes avec Google Fonts.
                child: Text(
                  "Create an \n  account",
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            // Panneau blanc positionné sur l'en-tête, contenant le formulaire.
            // Positioned fixe le panneau sous l'en-tête et sur toute la largeur.
            Positioned(
              top: 160,
              left: 0,
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  // BorderRadius arrondit uniquement les coins supérieurs.
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    // BoxShadow ajoute une ombre sous l'en-tête du panneau.
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                // Column empile verticalement tous les widgets du formulaire.
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // SizedBox crée un espace vertical fixe.
                      SizedBox(height: 45),
                      // Bouton alternatif permettant une inscription avec Google.
                      // FractionallySizedBox limite sa largeur à 90 % de l'écran.
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        // OutlinedButton.icon affiche une image suivie d'un texte.
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(),
                          onPressed: () {},
                          icon: Image.asset(
                            'assets/images/google.png',
                            width: 25,
                            height: 45,
                          ),
                          label: Text(
                            "Sign With Google",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      // Text affiche simplement le séparateur « or ».
                      Text(
                        "or",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      SizedBox(height: 15),
                      // Prénom et nom sont placés côte à côte sur une même ligne.
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        // Row place les deux champs sur une seule ligne.
                        child: Row(
                          children: [
                            // Expanded partage l'espace disponible avec l'autre champ.
                            Expanded(
                              // TextField permet la saisie du prénom.
                              child: TextField(
                                style: GoogleFonts.inter(fontSize: 14),
                                decoration: InputDecoration(
                                  // filled et fillColor donnent un fond gris au champ.
                                  filled: true,
                                  fillColor: const Color(0xFFF5F5F5),
                                  hintText: 'First Name',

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
                            // SizedBox sépare horizontalement les deux champs.
                            SizedBox(width: 8),

                            Expanded(
                              // TextField permet la saisie du nom.
                              child: TextField(
                                style: GoogleFonts.inter(fontSize: 14),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color(0xFFF5F5F5),
                                  hintText: 'Last Name',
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
                      SizedBox(height: 10),
                      // Champ de saisie de l'adresse électronique.
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        // TextField avec fond gris arrondi pour l'adresse e-mail.
                        child: TextField(
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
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
                      SizedBox(height: 10),
                      // Champ mot de passe accompagné de son bouton de visibilité.
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        // Row sépare le champ de texte du bouton de visibilité.
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              // obscureText masque les caractères selon l'état.
                              child: TextField(
                                obscureText: !_isVisible,
                                textInputAction: TextInputAction.done,
                                autofillHints: const [
                                  AutofillHints.newPassword,
                                ],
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
                              // TextField readOnly sert uniquement de contenant visuel
                              // pour placer l'icône de visibilité à droite.
                              child: TextField(
                                readOnly: true,
                                decoration: InputDecoration(
                                  suffixIcon: Center(
                                    // IconButton exécute une action au clic.
                                    child: IconButton(
                                      // Icon sélectionne l'icône selon la visibilité.
                                      icon: Icon(
                                        _isVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off_outlined,
                                      ),
                                      onPressed: () {
                                        // setState permet de redessiner l'interface
                                        // après avoir changé l'état du mot de passe.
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
                      // Bouton principal de validation de l'inscription.
                      FractionallySizedBox(
                        widthFactor: 0.9,
                        // ElevatedButton crée un bouton élevé avec fond noir.
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0.1,
                            backgroundColor: Colors.black87,
                            padding: EdgeInsets.only(top: 20, bottom: 22),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Create account",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      // Texte riche : certains mots affichent une SnackBar au clic.
                      // RichText combine plusieurs styles dans un même texte.
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.black,
                          ),
                          children: [
                            // TextSpan représente une partie du texte avec son style.
                            const TextSpan(
                              text: '''  By logging in to your account, you agree\n to our ''',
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
                                  // ScaffoldMessenger affiche une notification en bas.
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
                              ),
                            ),
                            TextSpan(
                              text: "Terms of Service",
                              style: GoogleFonts.inter(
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
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      // Accès à la page de connexion pour les utilisateurs existants.
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            const TextSpan(text: '''  Have an account ? '''),
                            TextSpan(
                              text: " Log In Here",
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
                                      ) => const LoginPage(),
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
                                                  begin: const Offset(
                                                    -1.0,
                                                    0.0,
                                                  ),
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
