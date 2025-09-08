import 'package:flutter/material.dart';
import '../models/sport.dart';

class DetailPage extends StatelessWidget {
  final Sport sport;

  const DetailPage({
    super.key,
    required this.sport,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(sport.title), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(sport.image, fit: BoxFit.cover),
            Text(sport.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orangeAccent)),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                sport.description,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 16, 
                  color: Colors.deepOrangeAccent
                ),
              ),
            ),
            const SizedBox(height: 20),

            // * Bouton de Retour:
            ElevatedButton.icon(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: const Icon(Icons.home, color: Colors.white), 
              label: const Text("Retour à l'acceuil"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                //textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
/*
class DetailPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const DetailPage({super.key, required this.imagePath, required this.title, required this.description});
  
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détail du sport"),
        centerTitle: true,
      ),
      body: SingleChildScrollView( // * ===> Pour éviter OverFlow
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Hero(
              tag: imagePath, // Même tag que dans la page précédente pour l'animation
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  imagePath ,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(31.0), // Espace autour du texte 
              child:  Text(
                textAlign: TextAlign.justify,
                description,
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrangeAccent,
                //background: Paint()..color = const Color.fromARGB(255, 184, 49, 8),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
          ]
        ),
      ),
    );
  }
}
 */