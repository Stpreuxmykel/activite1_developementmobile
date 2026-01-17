// import 'package:flutter/material.dart';
// import 'database/database_manager.dart';
// import 'model/redacteur.dart';

// class RedacteurInterface extends StatefulWidget {
//   const RedacteurInterface({Key? key}) : super(key: key);

//   @override
//   _RedacteurInterfaceState createState() => _RedacteurInterfaceState();
// }

// class _RedacteurInterfaceState extends State<RedacteurInterface> {
//   final _formKey = GlobalKey<FormState>();
//   final _nomController = TextEditingController();
//   final _prenomController = TextEditingController();
//   final _emailController = TextEditingController();

//   late List<Redacteur> _redacteurs = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _refreshRedacteurs();
//   }

//   Future<void> _refreshRedacteurs() async {
//     setState(() => _isLoading = true);
//     _redacteurs = await DatabaseManager.instance.getAllRedacteurs();
//     setState(() => _isLoading = false);
//   }

//   Future<void> _ajouterRedacteur() async {
//     if (_formKey.currentState!.validate()) {
//       final nouveauRedacteur = Redacteur.sansId(
//         nom: _nomController.text,
//         prenom: _prenomController.text,
//         email: _emailController.text,
//       );

//       await DatabaseManager.instance.insertRedacteur(nouveauRedacteur);
//       _refreshRedacteurs();
//       _viderChamps();
//     }
//   }

//   Future<void> _modifierRedacteur(Redacteur redacteur) async {
//     _nomController.text = redacteur.nom;
//     _prenomController.text = redacteur.prenom;
//     _emailController.text = redacteur.email;

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Modifier un rédacteur'),
//         content: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TextFormField(
//                   controller: _nomController,
//                   decoration: const InputDecoration(labelText: 'Nom'),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Veuillez entrer un nom';
//                     }
//                     return null;
//                   },
//                 ),
//                 TextFormField(
//                   controller: _prenomController,
//                   decoration: const InputDecoration(labelText: 'Prénom'),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Veuillez entrer un prénom';
//                     }
//                     return null;
//                   },
//                 ),
//                 TextFormField(
//                   controller: _emailController,
//                   decoration: const InputDecoration(labelText: 'Email'),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Veuillez entrer un email';
//                     }
//                     return null;
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Annuler'),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               if (_formKey.currentState!.validate()) {
//                 final redacteurModifie = Redacteur(
//                   id: redacteur.id,
//                   nom: _nomController.text,
//                   prenom: _prenomController.text,
//                   email: _emailController.text,
//                 );

//                 await DatabaseManager.instance.updateRedacteur(redacteurModifie);
//                 _refreshRedacteurs();
//                 _viderChamps();
//                 Navigator.pop(context);
//               }
//             },
//             child: const Text('Modifier'),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _supprimerRedacteur(int id) async {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Confirmer la suppression'),
//         content: const Text('Êtes-vous sûr de vouloir supprimer ce rédacteur ?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Annuler'),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               await DatabaseManager.instance.deleteRedacteur(id);
//               _refreshRedacteurs();
//               Navigator.pop(context);
//             },
//             child: const Text('Supprimer'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _viderChamps() {
//     _nomController.clear();
//     _prenomController.clear();
//     _emailController.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Gestion des rédacteurs'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   TextFormField(
//                     controller: _nomController,
//                     decoration: const InputDecoration(labelText: 'Nom'),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Veuillez entrer un nom';
//                       }
//                       return null;
//                     },
//                   ),
//                   TextFormField(
//                     controller: _prenomController,
//                     decoration: const InputDecoration(labelText: 'Prénom'),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Veuillez entrer un prénom';
//                       }
//                       return null;
//                     },
//                   ),
//                   TextFormField(
//                     controller: _emailController,
//                     decoration: const InputDecoration(labelText: 'Email'),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Veuillez entrer un email';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton.icon(
//                     onPressed: _ajouterRedacteur,
//                     icon: const Icon(Icons.add),
//                     label: const Text('Ajouter un rédacteur'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Expanded(
//             child: _isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : ListView.builder(
//                     itemCount: _redacteurs.length,
//                     itemBuilder: (context, index) {
//                       final redacteur = _redacteurs[index];
//                       return ListTile(
//                         title: Text('${redacteur.nom} ${redacteur.prenom}'),
//                         subtitle: Text(redacteur.email),
//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             IconButton(
//                               icon: const Icon(Icons.edit),
//                               onPressed: () => _modifierRedacteur(redacteur),
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.delete),
//                               onPressed: () => _supprimerRedacteur(redacteur.id!),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _nomController.dispose();
//     _prenomController.dispose();
//     _emailController.dispose();
//     super.dispose();
//   }
// }




import 'package:flutter/material.dart';
import 'database/database_manager.dart';
import 'model/redacteur.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({Key? key}) : super(key: key);

  @override
  _RedacteurInterfaceState createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  
  List<Redacteur> _redacteurs = [];
  bool _isLoading = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _chargerRedacteurs();
  }

  Future<void> _chargerRedacteurs() async {
    setState(() {
      _isLoading = true;
    });
    
    try {
      final liste = await DatabaseManager.instance.getAllRedacteurs();
      setState(() {
        _redacteurs = liste;
        _isLoading = false;
      });
    } catch (e) {
      print("Erreur lors du chargement: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _ajouterRedacteur() async {
    if (_formKey.currentState!.validate()) {
      final nouveauRedacteur = Redacteur.sansId(
        nom: _nomController.text,
        prenom: _prenomController.text,
        email: _emailController.text,
      );

      try {
        await DatabaseManager.instance.insertRedacteur(nouveauRedacteur);
        
        // VIDER LES CHAMPS
        _nomController.clear();
        _prenomController.clear();
        _emailController.clear();
        
        // RECHARGER LA LISTE IMMÉDIATEMENT
        await _chargerRedacteurs();
        
        // AFFICHER UN MESSAGE DE CONFIRMATION
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Rédacteur ajouté avec succès!'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
        
        // RÉINITIALISER LE FORMULAIRE
        _formKey.currentState!.reset();
        
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _modifierRedacteur(Redacteur redacteur) async {
    // Créer de nouveaux contrôleurs pour la boîte de dialogue
    final nomController = TextEditingController(text: redacteur.nom);
    final prenomController = TextEditingController(text: redacteur.prenom);
    final emailController = TextEditingController(text: redacteur.email);
    
    final dialogFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier le rédacteur'),
        content: SingleChildScrollView(
          child: Form(
            key: dialogFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le nom est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: prenomController,
                  decoration: const InputDecoration(
                    labelText: 'Prénom',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le prénom est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'L\'email est obligatoire';
                    }
                    if (!value.contains('@')) {
                      return 'Email invalide';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (dialogFormKey.currentState!.validate()) {
                final redacteurModifie = Redacteur(
                  id: redacteur.id,
                  nom: nomController.text,
                  prenom: prenomController.text,
                  email: emailController.text,
                );

                try {
                  await DatabaseManager.instance.updateRedacteur(redacteurModifie);
                  await _chargerRedacteurs();
                  Navigator.pop(context);
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Rédacteur modifié avec succès!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Erreur: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  Future<void> _supprimerRedacteur(Redacteur redacteur) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer la suppression'),
        content: Text('Voulez-vous vraiment supprimer ${redacteur.prenom} ${redacteur.nom} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await DatabaseManager.instance.deleteRedacteur(redacteur.id!);
                await _chargerRedacteurs();
                Navigator.pop(context);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Rédacteur supprimé avec succès!'),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Erreur: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des rédacteurs'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // FORMULAIRE D'AJOUT
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Ajouter un nouveau rédacteur',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nomController,
                        decoration: const InputDecoration(
                          labelText: 'Nom',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir un nom';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _prenomController,
                        decoration: const InputDecoration(
                          labelText: 'Prénom',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir un prénom';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez saisir un email';
                          }
                          if (!value.contains('@')) {
                            return 'Email invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _ajouterRedacteur,
                        icon: const Icon(Icons.add),
                        label: const Text('Ajouter le rédacteur'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // TITRE DE LA LISTE
            Row(
              children: [
                const Icon(Icons.list, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Liste des rédacteurs (${_redacteurs.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // LISTE DES RÉDACTEURS
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.blue),
                          SizedBox(height: 16),
                          Text('Chargement des rédacteurs...'),
                        ],
                      ),
                    )
                  : _redacteurs.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.people_outline,
                                size: 80,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Aucun rédacteur enregistré',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              const Text(
                                'Ajoutez votre premier rédacteur ci-dessus',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: _redacteurs.length,
                          itemBuilder: (context, index) {
                            final redacteur = _redacteurs[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  children: [
                                    // Avatar avec initiale
                                    CircleAvatar(
                                      backgroundColor: Colors.blue,
                                      radius: 24,
                                      child: Text(
                                        redacteur.nom[0].toUpperCase(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    
                                    // Informations du rédacteur
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${redacteur.prenom} ${redacteur.nom}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.email,
                                                size: 14,
                                                color: Colors.grey[600],
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                redacteur.email,
                                                style: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // BOUTONS D'ACTION
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // Bouton Modifier
                                        IconButton(
                                          icon: const Icon(Icons.edit, color: Colors.blue),
                                          onPressed: () => _modifierRedacteur(redacteur),
                                          tooltip: 'Modifier',
                                        ),
                                        // Bouton Supprimer
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () => _supprimerRedacteur(redacteur),
                                          tooltip: 'Supprimer',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}