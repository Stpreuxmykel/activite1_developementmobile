// Créez un fichier `lib/database/mock_database_manager.dart`

import '../model/redacteur.dart';

class MockDatabaseManager {
  static final MockDatabaseManager instance = MockDatabaseManager._init();
  List<Redacteur> _redacteurs = [];
  int _nextId = 1;

  MockDatabaseManager._init();

  Future<int> insertRedacteur(Redacteur redacteur) async {
    final newRedacteur = Redacteur(
      id: _nextId++,
      nom: redacteur.nom,
      prenom: redacteur.prenom,
      email: redacteur.email,
    );
    _redacteurs.add(newRedacteur);
    return newRedacteur.id!;
  }

  Future<List<Redacteur>> getAllRedacteurs() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simule un délai
    return List.from(_redacteurs);
  }

  Future<int> updateRedacteur(Redacteur redacteur) async {
    final index = _redacteurs.indexWhere((r) => r.id == redacteur.id);
    if (index != -1) {
      _redacteurs[index] = redacteur;
      return 1;
    }
    return 0;
  }

  Future<int> deleteRedacteur(int id) async {
    final initialLength = _redacteurs.length;
    _redacteurs.removeWhere((r) => r.id == id);
    return initialLength - _redacteurs.length;
  }
}


