import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/delayed_animation.dart';
import 'package:test/login_page.dart';
import 'package:test/main.dart';
import 'package:test/social_page.dart';

const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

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
                          Icons.waving_hand,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bienvenue!",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Découvrez e-permission",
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
                          // Section Welcome Page Title
                          DelayedAnimation(
                            animationDelay: 1000,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.home,
                                  color: Colors.black,
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Bienvenue",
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
                          // Image principale avec animation
                          DelayedAnimation(
                            animationDelay: 1500,
                            child: Center(
                              child: Container(
                                height: 200,
                                child: Image.asset('images/premier plan.png'),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          // Description avec animation
                          DelayedAnimation(
                            animationDelay: 2000,
                            child: Container(
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: d_green.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.description,
                                    color: d_green,
                                    size: 50,
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "Simplifiez vos demandes de permission",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "Oubliez les formalités administratives complexes. Notre application vous permet de gérer vos permissions facilement et efficacement.",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black54,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          // Bouton principal
                          DelayedAnimation(
                            animationDelay: 2500,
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
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LoginPage(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'COMMENCER MAINTENANT!',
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
                            animationDelay: 3000,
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
                            animationDelay: 3500,
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildFeatureCard(
                                    Icons.info_outline,
                                    "Découvrir",
                                    "En savoir plus sur l'app",
                                    context,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildFeatureCard(
                                    Icons.contact_support,
                                    "Support",
                                    "Besoin d'aide?",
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

  // Widget pour construire chaque carte de fonctionnalité
  Widget _buildFeatureCard(IconData icon, String title, String subtitle, BuildContext context) {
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
