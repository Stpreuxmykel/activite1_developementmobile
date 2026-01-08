import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

// Premier StatelessWidget : configuration de l'application
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false, // Désactive la bannière de débogage
      // home: const pageAccueil(), // Page d'accueil de l'application

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Exemple de ListView.builder'),
        ),
        body: MalisteViewBuilder(),
      )
    );
  }
}


class MalisteViewBuilder extends StatelessWidget{
  final List <String> items = ['Element1', 'Element2', 'Element3'];

  @override
  Widget build(BuildContext context){
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index){
        return ListTile(
          title: Text(items[index]),
          //  Vous pouvez personnaliser each element here
          onTap: () {
            //  Code à exécuter lorsqu'un élément est tapé
          },
        );
      }
    );
  }
}



// Deuxième StatelessWidget : page d'accueil

// class pageAccueil extends StatelessWidget {
//   const pageAccueil({super.key});

//   @override
//   Widget build(BuildContext context) {


// //   POUR LES STYLES DU BUTTON 

//     // final ButtonStyle stylebouton = ElevatedButton.styleFrom(
//     //   backgroundColor: Colors.green,

//     //   padding: const EdgeInsets.all(10),
//     //   textStyle: const TextStyle(fontSize: 25),
//     //   shape: const RoundedRectangleBorder(
//     //     borderRadius: BorderRadius.all(Radius.circular(20)),
//     //   )
//     // );

    
//     // AlertDialog(
//     //   title: Text('Titre de la boîte de dialogue'),
//     //   content: Text('Contenu de la boîte de dialogue'),
//     //   actions: <Widget>[
//     //     TextButton(
//     //       onPressed: () {
//     //         // Code à exécuter lorsque le bouton est pressé
//     //         Navigator.of(context).pop(); // Ferme la boîte de dialogue
//     //       },
//     //       child: Text('Bouton'),
//     //     ),
//     //   ],
//     // )


//     return Scaffold(
//       // Barre d'application en haut
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.menu), // Icône menu
//           onPressed: () {}, // Action vide pour l'instant
//         ),
//         title: const Text('Magazine Infos'),
//         centerTitle: true, // Titre centré
//         backgroundColor: Colors.blue, // Couleur de fond conforme à la figure
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search), // Icône recherche
//             onPressed: () {}, // Action vide pour l'instant
//           ),
//         ],
//       ),
//       // Corps de l'application avec image 
//       body: Center(
//         // child: Image.asset('assets/images/magazinelnfo.jpg'),

//         // child: ElevatedButton(
//         //   onPressed: () {
//         //     debugPrint("Simple Click");
//         //   },
//         //   onLongPress: () {
//         //     debugPrint("Appui long");
//         //   },
//         //   child: const Text("Ceci est un ElevateButton")
//         // )

//         // child: TextButton(
//         //   onPressed: () {
//         //     debugPrint("Simple Click in TextButton");
//         //   },
//         //   onLongPress: (){
//         //     debugPrint("Appui long");
//         //   },
//         //   child: const Text("Ceci est un TextButton")
//         // )


//         //   child: OutlinedButton(
//         //   onPressed: () {
//         //     debugPrint("Simple Click in TextButton");
//         //   },
//         //   onLongPress: (){
//         //     debugPrint("Appui long");
//         //   },
//         //   child: const Text("Ceci est un TextButton")
//         // )


//         // child: Icon(
//         //   Icons.search,
//         //   color: Colors.blue,
//         //   size: 70.0
//         // )

//       //  ICON AVEC BUTTON 

//       // child: ElevatedButton.icon(
//       //   icon: const Icon(Icons.email),
//       //   label: Text("Button Avec Icone"),
//       //   onPressed: () {
//       //      debugPrint("Simple Click");
//       //   },
//       //   onLongPress: () {
//       //     debugPrint("Appui long");
//       //   },   
//       // )



//       // child: ElevatedButton.icon(
//       //   icon: const Icon(Icons.email),
//       //   label: Text("Button Avec Icone"),
//       //   style: stylebouton,
//       //   onPressed: () {
//       //      debugPrint("Simple Click");
//       //   },
//       //   onLongPress: () {
//       //     debugPrint("Appui long");
//       //   },   
//       // )


//      child: ElevatedButton(
//        style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.blue,
//        ),

//        onPressed: () {
//           showDialog(context: context, 
//           builder: (BuildContext context) {
//             return AlertDialog(
//               title: const Text('Boite de dialogue de test'),
//               content: const Text('Ceci est une boite de Dialogue'),
//               actions: <Widget>[
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).pop();
//                   },
//                   child: const Text('Fermer'),
//                 ),
//               ],
//             );
//           },
//         );
//        },

//        child: const Text('Bouton avec boite de dialogue'),
//      )

//       ),


//       // Bouton flottant
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           // Affiche un message dans la console
//           print('Tu as cliqué dessus');
//         },
//         backgroundColor: Colors.blue, // Couleur de fond
//         child: const Text('Click'), // Texte sur le bouton
//       ),
//     );
//   }
// }




