import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:test/delayed_animation.dart';
import 'package:test/home_page.dart';
import 'package:test/main.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'forgot_password_page.dart';
import 'signup_page.dart';

const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: d_blue,
        centerTitle: true,
        title: Image.asset(
          'images/E de permission 7 v2.png',
          height: 40,
        ),
      ),
      body: Container(
        color: d_blue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section de profil avec animation
                DelayedAnimation(
                  animationDelay: 500,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: d_green,
                        radius: 30,
                        child: Icon(
                          Icons.login,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Connexion",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Accédez à votre compte",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                // Expanded Container pour s'étendre jusqu'en bas
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Login Page Title incluse dans le Container
                          DelayedAnimation(
                            animationDelay: 1000,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.account_circle,
                                  color: Colors.black,
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Se connecter",
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 30),
                          LoginForm(),
                          SizedBox(height: 20),
                          // Section Options supplementaires
                          DelayedAnimation(
                            animationDelay: 3500,
                            child: Text(
                              "Options supplementaires",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          // Cartes d'options
                          DelayedAnimation(
                            animationDelay: 4000,
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildOptionCard(
                                    Icons.help_outline,
                                    "Aide",
                                    "Besoin d'assistance?",
                                    context,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildOptionCard(
                                    Icons.info_outline,
                                    "À propos",
                                    "En savoir plus",
                                    context,
                                  ),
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
        ),
      ),
    );
  }

  // Widget pour construire chaque carte d'option
  Widget _buildOptionCard(IconData icon, String title, String subtitle, BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: d_green.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: d_green,
            size: 30,
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  var _obscureText = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login(BuildContext context) {
    final email = _emailController.text;
    final password = _passwordController.text;

    if (email.isEmpty || !RegExp(r'^[^@]+@sndi\.ci$').hasMatch(email)) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Erreur',
        desc:
            'Veuillez saisir une adresse e-mail valide avec le domaine @sndi.ci.',
        btnOkOnPress: () {},
      ).show();
      return;
    }

    if (password.isEmpty || password.length < 6) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Erreur',
        desc: 'Le mot de passe doit comporter au moins 6 caractères.',
        btnOkOnPress: () {},
      ).show();
      return;
    }

    AwesomeDialog(
      context: context,
      dialogType: DialogType.success,
      animType: AnimType.rightSlide,
      title: 'Succès',
      desc: 'Connexion réussie !',
      btnOkOnPress: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HomePage(),
          ),
        );
      },
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Champ Email
        DelayedAnimation(
          animationDelay: 1500,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
            ),
            child: TextField(
              controller: _emailController,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.email_outlined,
                  color: d_green,
                  size: 22,
                ),
                hintText: 'Email',
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 0,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        // Champ Mot de passe
        DelayedAnimation(
          animationDelay: 2000,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
            ),
            child: TextField(
              controller: _passwordController,
              obscureText: _obscureText,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.lock_outline,
                  color: d_green,
                  size: 22,
                ),
                hintText: 'Mot de passe',
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: d_green,
                    size: 22,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 0,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 30),
        // Liens Mot de passe oublié et S'inscrire
        DelayedAnimation(
          animationDelay: 2500,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgotPasswordPage(),
                    ),
                  );
                },
                child: Text(
                  "Mot de passe oublié ?",
                  style: GoogleFonts.poppins(
                    color: d_green,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignUpPage(),
                    ),
                  );
                },
                child: Text(
                  "S'inscrire",
                  style: GoogleFonts.poppins(
                    color: d_green,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 40),
        // Bouton de connexion
        DelayedAnimation(
          animationDelay: 3000,
          child: Container(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: d_green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              onPressed: () => _login(context),
              child: Text(
                'Se connecter',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}