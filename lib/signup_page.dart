import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/delayed_animation.dart';
import 'package:test/login_page.dart';

const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey =
      GlobalKey<FormState>(); // Clé globale pour valider le formulaire
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _departmentController = TextEditingController();
  final _roleController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureTextPassword = true; // Contrôle de la visibilité du mot de passe
  bool _obscureTextConfirmPassword =
      true; // Contrôle de la visibilité de la confirmation du mot de passe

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
                          Icons.person_add,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Inscription",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Créez votre compte",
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
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section SignUp Page Title
                            DelayedAnimation(
                              animationDelay: 1000,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.app_registration,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "Créer un compte",
                                    style: TextStyle(
                                      fontSize: 22,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),
                            // Description avec animation
                            DelayedAnimation(
                              animationDelay: 1500,
                              child: Container(
                                padding: EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: d_green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  "Remplissez vos informations personnelles pour créer votre compte e-Permission",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            SizedBox(height: 30),
                            // Champs de texte avec animations différées
                            DelayedAnimation(
                              animationDelay: 2000,
                              child: _buildTextField("Nom", _lastNameController),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 2200,
                              child: _buildTextField("Prénom", _firstNameController),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 2400,
                              child: _buildTextField("Département", _departmentController),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 2600,
                              child: _buildTextField("Rôle", _roleController),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 2800,
                              child: _buildTextField("Email", _emailController,
                                  keyboardType: TextInputType.emailAddress),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 3000,
                              child: _buildPasswordTextField(
                                  "Mot de Passe", _passwordController, _obscureTextPassword,
                                  (value) {
                                setState(() {
                                  _obscureTextPassword = value;
                                });
                              }),
                            ),
                            SizedBox(height: 20),
                            DelayedAnimation(
                              animationDelay: 3200,
                              child: _buildPasswordTextField(
                                  "Confirmation Mot de Passe",
                                  _confirmPasswordController,
                                  _obscureTextConfirmPassword, (value) {
                                setState(() {
                                  _obscureTextConfirmPassword = value;
                                });
                              }),
                            ),
                            SizedBox(height: 30),
                            // Bouton d'inscription avec animation différée
                            DelayedAnimation(
                              animationDelay: 3400,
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
                                  onPressed: _signUp,
                                  child: Text(
                                    'S\'INSCRIRE',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                            // Section Options supplementaires
                            DelayedAnimation(
                              animationDelay: 3600,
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
                              animationDelay: 3800,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildFeatureCard(
                                      Icons.login,
                                      "Connexion",
                                      "Déjà un compte?",
                                      context,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: _buildFeatureCard(
                                      Icons.help_outline,
                                      "Aide",
                                      "Besoin d'assistance?",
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Méthode pour construire un champ de texte avec une validation
  Widget _buildTextField(String label, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          prefixIcon: Icon(
            _getIconForField(label),
            color: d_green,
            size: 22,
          ),
          hintText: label,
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
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Veuillez entrer votre $label';
          }
          return null;
        },
      ),
    );
  }

  // Méthode pour construire un champ de texte pour le mot de passe avec une icône de visibilité
  Widget _buildPasswordTextField(String label, TextEditingController controller,
      bool obscureText, Function(bool) toggleVisibility) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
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
          hintText: label,
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey.shade600,
            fontSize: 16,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
              color: d_green,
              size: 22,
            ),
            onPressed: () {
              toggleVisibility(!obscureText);
            },
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 0,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Veuillez entrer votre $label';
          }
          return null;
        },
      ),
    );
  }

  // Méthode pour la gestion de l'inscription
  void _signUp() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Les mots de passe ne correspondent pas.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Logique pour la création de compte
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Inscription réussie !'),
          backgroundColor: Colors.green,
        ),
      );

      // Redirection vers la page de connexion après l'inscription
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
  }

  // Méthode pour obtenir l'icône appropriée pour chaque champ
  IconData _getIconForField(String label) {
    switch (label.toLowerCase()) {
      case 'nom':
      case 'prénom':
        return Icons.person_outline;
      case 'département':
        return Icons.business_outlined;
      case 'rôle':
        return Icons.work_outline;
      case 'email':
        return Icons.email_outlined;
      default:
        return Icons.text_fields;
    }
  }

  // Widget pour construire chaque carte de fonctionnalité
  Widget _buildFeatureCard(IconData icon, String title, String subtitle, BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (title == "Connexion") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
          );
        }
      },
      child: Container(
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
      ),
    );
  }
}
