//import 'package:app_2/models/sport.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_banner.dart'; //import 'package:app_2/widgets/custom_button.dart';
import '../models/sport.dart';
import 'detail_page.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;


  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 // int _counter = 0;
 String message = 'Gallery OF Sports';

 // * Déclaration de la class "SPORT", créer sur le Modèl:
  final List<Sport> sports = [
    Sport(
      image: "assets/image/1.jpg", 
      title: "Cardio Training", 
      description: "Le cardio training, ou entraînement cardiovasculaire, est une activité physique visant à améliorer l'endurance et la santé du cœur en augmentant la fréquence cardiaque sur une période prolongée. Il inclut des exercices comme la course, le vélo, la natation et la danse, qui stimulent le système cardiovasculaire, renforcent le cœur et les poumons, et favorisent la perte de poids. Le cardio training est bénéfique pour réduire le risque de maladies cardiovasculaires, améliorer la circulation sanguine et augmenter l'énergie globale."
      ),
    Sport(
      image: "assets/image/2.jpg", 
      title: "Volley Ball", 
      description: "Le volley-ball est un sport d'équipe dynamique qui se joue avec un ballon et un filet. Deux équipes de six joueurs s'affrontent sur un terrain divisé par un filet, l'objectif étant de faire passer le ballon au-dessus du filet pour qu'il touche le sol dans le camp adverse, tout en empêchant l'équipe adverse de faire de même. Le jeu commence par un service, et les équipes alternent entre attaque et défense, utilisant des techniques telles que la passe, la manchette, le smash et le bloc pour contrôler le ballon. Le volley-ball exige des compétences en coordination, en agilité et en travail d'équipe, et il est apprécié pour son rythme rapide et son aspect social."
      ),
    Sport(
      image: "assets/image/3.jpg",
      title: "WorkOut Training",
      description: "Le workout training, ou entraînement physique, est une routine d'exercices conçue pour améliorer la condition physique générale, la force musculaire, l'endurance et la flexibilité. Il peut inclure une variété d'activités telles que la musculation, les exercices cardiovasculaires, le yoga et les étirements. Un programme de workout training bien structuré comprend généralement des échauffements, des exercices ciblant différents groupes musculaires, et des périodes de récupération. L'objectif est de promouvoir un mode de vie sain, de prévenir les blessures et d'améliorer le bien-être mental et physique.",
    ),
    Sport(
      image: "assets/image/4.jpg", 
      title: "Running Training", 
      description: "Le running, aussi appelé jogging ou course à pied, est un sport consistant à se déplacer rapidement à pied, avec une phase où les pieds ne touchent pas le sol. Pour bien débuter, il est recommandé de commencer doucement, en alternant marche et course, d'adopter une bonne technique (épaules relâchées, bras semi-fléchis, respiration abdominale) et d'être régulier pour éviter les blessures et améliorer sa condition physique progressivement. Le running est bénéfique pour la santé cardiovasculaire, la gestion du poids et le bien-être mental."
    ),
    Sport(
      image: "assets/image/5.jpg", 
      title: "Relax Training", 
      description: "Le relax training, ou entraînement de relaxation, est une pratique visant à réduire le stress et à améliorer le bien-être mental et physique. Il comprend des techniques telles que la respiration profonde, la méditation, le yoga et la relaxation musculaire progressive. Ces exercices aident à calmer l'esprit, à relâcher les tensions corporelles et à favoriser un état de détente profonde. Le relax training est bénéfique pour gérer l'anxiété, améliorer le sommeil, augmenter la concentration et promouvoir une meilleure santé globale."
     ),
     Sport(
      image: "assets/image/6.jpg",
      title: "Tennis Training",
      description: "Le tennis est un sport de raquette qui se joue en simple (un contre un) ou en double (deux contre deux) sur un court divisé par un filet. Les joueurs utilisent des raquettes pour frapper une balle en caoutchouc recouverte de feutre, dans le but de la faire rebondir dans le camp adverse. Le jeu commence par un service, et les points sont marqués lorsque l'adversaire ne parvient pas à renvoyer la balle correctement. Le tennis exige des compétences en agilité, en coordination œil-main, en stratégie et en endurance. C'est un sport populaire à la fois pour la compétition et la récréation.",
    ),   

  ];

  // Liste Dynamique des images:
  /*
  final List<Map<String, String>> items = [
    {"image": "assets/image/1.jpg",
    "title": "Cardio Training",
    "description":"Le cardio training, ou entraînement cardiovasculaire, est une activité physique visant à améliorer l'endurance et la santé du cœur en augmentant la fréquence cardiaque sur une période prolongée. Il inclut des exercices comme la course, le vélo, la natation et la danse, qui stimulent le système cardiovasculaire, renforcent le cœur et les poumons, et favorisent la perte de poids. Le cardio training est bénéfique pour réduire le risque de maladies cardiovasculaires, améliorer la circulation sanguine et augmenter l'énergie globale."},
    {"image": "assets/image/2.jpg",
    "title": "Volley Ball",
    "description":"Le volley-ball est un sport d'équipe dynamique qui se joue avec un ballon et un filet. Deux équipes de six joueurs s'affrontent sur un terrain divisé par un filet, l'objectif étant de faire passer le ballon au-dessus du filet pour qu'il touche le sol dans le camp adverse, tout en empêchant l'équipe adverse de faire de même. Le jeu commence par un service, et les équipes alternent entre attaque et défense, utilisant des techniques telles que la passe, la manchette, le smash et le bloc pour contrôler le ballon. Le volley-ball exige des compétences en coordination, en agilité et en travail d'équipe, et il est apprécié pour son rythme rapide et son aspect social."},
    {"image": "assets/image/3.jpg",
    "title": "WorkOut Training",
    "description":"Le workout training, ou entraînement physique, est une routine d'exercices conçue pour améliorer la condition physique générale, la force musculaire, l'endurance et la flexibilité. Il peut inclure une variété d'activités telles que la musculation, les exercices cardiovasculaires, le yoga et les étirements. Un programme de workout training bien structuré comprend généralement des échauffements, des exercices ciblant différents groupes musculaires, et des périodes de récupération. L'objectif est de promouvoir un mode de vie sain, de prévenir les blessures et d'améliorer le bien-être mental et physique."},
    {"image": "assets/image/4.jpg",
    "title": "Running Training",
    "description":"Le running, aussi appelé jogging ou course à pied, est un sport consistant à se déplacer rapidement à pied, avec une phase où les pieds ne touchent pas le sol. Pour bien débuter, il est recommandé de commencer doucement, en alternant marche et course, d'adopter une bonne technique (épaules relâchées, bras semi-fléchis, respiration abdominale) et d'être régulier pour éviter les blessures et améliorer sa condition physique progressivement. Le running est bénéfique pour la santé cardiovasculaire, la gestion du poids et le bien-être mental."},
    {"image": "assets/image/5.jpg",
    "title": "Relax Training",
    "description":"Le relax training, ou entraînement de relaxation, est une pratique visant à réduire le stress et à améliorer le bien-être mental et physique. Il comprend des techniques telles que la respiration profonde, la méditation, le yoga et la relaxation musculaire progressive. Ces exercices aident à calmer l'esprit, à relâcher les tensions corporelles et à favoriser un état de détente profonde. Le relax training est bénéfique pour gérer l'anxiété, améliorer le sommeil, augmenter la concentration et promouvoir une meilleure santé globale."},
    {"image": "assets/image/6.jpg",
    "title": "Tennis Training",
    "description":"Le tennis est un sport de raquette qui se joue en simple (un contre un) ou en double (deux contre deux) sur un court divisé par un filet. Les joueurs utilisent des raquettes pour frapper une balle en caoutchouc recouverte de feutre, dans le but de la faire rebondir dans le camp adverse. Le jeu commence par un service, et les points sont marqués lorsque l'adversaire ne parvient pas à renvoyer la balle correctement. Le tennis exige des compétences en agilité, en coordination œil-main, en stratégie et en endurance. C'est un sport populaire à la fois pour la compétition et la récréation."},
  ];
  */

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("**** SPORTS ****"),
        centerTitle: true,
      ),
      
      body: Container(
        padding: const EdgeInsets.all(20),
        color: const Color.fromARGB(255, 192, 118, 6),
        // *********************************************** Pour le SCROLL:
        child:SingleChildScrollView(
          child: Column(
            children: <Widget>[
              // * 1- Texte Dynamique
              Text(
                message,
                style: const TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold,
                  //background: Paint()..color = const Color.fromARGB(255, 184, 49, 8),
                  //backgroundColor: Colors.white,
                  //color: Colors.deepOrangeAccent[900],
                  ),
              ),
              const SizedBox(height: 20),

              // * 2- GridView
              GridView.builder( // Créer une gallery automatiquement.
                shrinkWrap: true, // Rétrécir la taille du widget à son contenu.
                physics: const NeverScrollableScrollPhysics(), // Pas de Scroll Interne
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount( // Combien de colonnes + espaces
                  crossAxisCount: 2, // 2 images par ligne, Nombre de colonnes
                  crossAxisSpacing: 10, // Espacement horizontal entre les images
                  mainAxisSpacing: 10, // Espacement vertical entre les images
                ),
                itemCount: sports.length,
                itemBuilder: (context, index){
                  final sport = sports[index];

                  return GestureDetector(
                    onTap: (){
                      // Quand on clique sur l'image, on ouvre une nouvelle page
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            imagePath: sport.image, // Chemin de l'image
                            title: sport.title, // Titre de l'image,
                            description : sport.description, // Description de l'image
                          ),
                        ),
                      );*/
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(sport: sport),
                        ),
                      );

                    },

                    child: Container(
                      // mainAxisAlignment: MainAxisAlignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ], // Coins arrondis (optionnel)
                        ),
                      child: Column(
                        children:[
                          Expanded(
                            child:Hero(
                              tag: sport, // Pour l'animation entre les pages
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child:AspectRatio(
                                  aspectRatio: 1, // Pour garder un format carré
                                  child: Image.asset(
                                    sport.image,
                                    fit: BoxFit.cover, // Pour que l'image couvre tout l'espace disponible
                                  ),
                                ), // Garde arrondi
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            sport.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      )
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 20),

              // * 3- Ligne des Icones:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children:<Widget> [
                  Icon(Icons.alarm_add_rounded, size: 40, color: Colors.brown[800]),
                  Icon(Icons.star_border_rounded, size: 40, color: Colors.brown[800]),
                  Icon(Icons.circle_notifications_outlined, size: 40, color: Colors.brown[800]),
                ],
              ),
              const SizedBox(height: 20),
              
              // * 4- Bouton:
              ElevatedButton(
                onPressed: (){
                  setState((){
                  message = "lequel du sport souhaitez l'appliquer ?";
                  });
                CustomBanner.show(
                  context, 
                  message: "Etes Vous sur de Quitter ?",
                  icon: Icons.warning_amber_rounded,
                  backgroundColor: Colors.redAccent,
                  actionLabel: "Confirmez",
                  onAction: (){
                    //Exemple: quitter la page ou afficher un message
                    Navigator.pop(context); // Pour quitter la page actuelle
                  } 
                  
                  );
                },
                child:  const Text("À vous de choisir, et Clickez SLVP !!",
                  style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrangeAccent,
                   
                  ),
                ),
                /*
                onPressed: () {
                  setState((){
                  message = "lequel du sport souhaitez l'appliquer ?";
                });
                ScaffoldMessenger.of(context).showMaterialBanner(
                  MaterialBanner(
                    padding: const EdgeInsets.all(20),
                    content: const Text("Etes Vous sur de Quitter ? ",
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    leading: const Icon(Icons.sports_basketball), 
                    backgroundColor: Colors.orangeAccent,
                    actions: [
                      TextButton(
                        onPressed: () => ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
                        child: const Text("OK"),
                      ),
                    ], 
                  ),
                );
                },
                child: const Text("À vous de choisir, et Clickez SLVP !!",
                  style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrangeAccent,
                   
                  ),
                ),*/
              ),
              const SizedBox(height: 20),

              // * 5- Ligne de textes:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Text("Acceil",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[800],
                    ),
                  ),
                  Text("Profil",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[800],
                    ),
                  ),
                  Text("Paramètres",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[800],
                    ),
                  ),
                ],
              ), 
              const SizedBox(height: 20),
            ],
          ),  
        ),
      ),
    );
  }
}