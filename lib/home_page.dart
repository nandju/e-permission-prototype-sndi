import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/nav_bar.dart';
import 'package:test/notification_page.dart';
import 'package:test/pdf_page.dart';
import 'package:test/permission_page.dart';
import 'package:test/politique_absences_page.dart';
import 'package:test/statistique_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(),
      appBar: AppBar(
        backgroundColor: d_blue,
        //elevation: 4,
        centerTitle: true,
        title: Image.asset(
          'images/E de permission 7 v2.png', // Remplacez par le chemin de votre logo
          height: 40,
        ),
       // actions: [
       //   IconButton(
       //     onPressed: () {
              // Action pour le bouton profil
        //    },
       //     icon: Icon(Icons.person, color: Colors.black),
       //   ),
       // ],
      ),
      body: Container(
        color: d_blue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section de profil
                const Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: d_green,
                      radius: 30,
                      child: Text(
                        "O",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Mr Gbambalé Oumar S.,",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Bon retour!",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section Home Page Title incluse dans le Container
                        Row(
                          children: [
                            Icon(
                              Icons.home,
                              color: Colors.black,
                              size: 30,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Accueil",
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // Carte Play Game
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PermissionPage()),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: d_green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.edit_note,
                                  color: d_green,
                                  size: 50,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Demander votre permission",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Vous pouvez demander une ou plusieurs permissions",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        // Section Some other features
                        Text(
                          "Options supplementaires",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),

                        // Cartes secondaires
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            children: [
                              _buildFeatureCard(
                                Icons.description,
                                "Politiques d'Abscences",
                                "Politiques d'Abscences",
                                context,
                                PolitiqueAbsencesPage(),
                              ),
                              _buildFeatureCard(
                                Icons.notifications,
                                "Notifications",
                                "Rester informer des différents statuts de votre demande",
                                context,
                                NotificationPage(),
                              ),
                              _buildFeatureCard(
                                Icons.picture_as_pdf,
                                "PDF",
                                "Extrait la version papier de votre permission",
                                context,
                                PdfPage(),
                              ),
                              _buildFeatureCard(
                                Icons.bar_chart,
                                "Statistiques",
                                "graphisme détaille des statuts de vos permissions",
                                context,
                                StatistiquePage(),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  // Widget pour construire chaque carte de fonctionnalité avec navigation
  Widget _buildFeatureCard(IconData icon, String title, String subtitle,
      BuildContext context, Widget destinationPage) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destinationPage),
        );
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
              size: 40,
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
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
