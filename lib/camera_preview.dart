// Importation des packages nécessaires
import 'package:flutter/material.dart';

// Définition de la classe CameraPreview comme un widget stateless
class CameraPreview extends StatelessWidget {
  const CameraPreview({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Conteneur pour l'image qui recouvre toute la surface de l'écran
          Positioned.fill(
            child: Image.asset(
              'images/background permission (1).jpg', // Remplacez par le chemin correct de votre image
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
