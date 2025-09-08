import 'package:flutter/material.dart';


class CustomBanner {
  static void show(
    BuildContext context, {
    required String message,
    IconData icon = Icons.sports_basketball, // Icon par défaut
    Color backgroundColor = Colors.orangeAccent, // Couleur par défaut
    String actionLabel = "OK", // Texte du bouton par défaut
    VoidCallback? onAction, // Action quand on clicke sur le bouton
    }) {

    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        padding: const EdgeInsets.all(20),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        leading: Icon(icon, color: Colors.white),
        backgroundColor: Colors.orangeAccent,
        actions: [
          TextButton(
            //onPressed: () => ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
              onPressed: (){
                if (onAction != null) {
                  onAction();
                }
                ScaffoldMessenger.of(context).hideCurrentMaterialBanner();

              },
            child: Text(
              actionLabel,
              style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
