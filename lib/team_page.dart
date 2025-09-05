import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/nav_bar.dart';

const Color d_green = Color(0xFF00A651);

class TeamPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white.withOpacity(0),
        title: Text(
          "Mon équipe",
          style: GoogleFonts.poppins(
            color: d_green,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      drawer: NavBar(),
      body: const Center(
        child: Text('Team Page', style: TextStyle(fontSize: 40)),
      ),
    );
  }
}
