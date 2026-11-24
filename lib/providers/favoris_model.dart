import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/destination.dart';

/// Favoris partagés par tous les écrans.
class FavorisModel extends ChangeNotifier {
  static const _cle = 'favoris';

  // favoris rangés par id : Map<String, Destination>
  final Map<String, Destination> _favoris = {};

  /// Vérifie si la destination est dans les favoris
  bool estFavori(Destination d) {
    return _favoris.containsKey(d.id);
  }

  /// Liste des destinations favorites en lecture seule
  List<Destination> get liste => List.unmodifiable(_favoris.values);

  /// Nombre total de favoris
  int get nombre => _favoris.length;

  /// Charge les favoris depuis SharedPreferences
  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    final chaines = prefs.getStringList(_cle) ?? [];
    _favoris.clear();
    for (final texte in chaines) {
      final json = jsonDecode(texte) as Map<String, dynamic>;
      final destination = Destination.fromJson(json);
      _favoris[destination.id] = destination;
    }
    notifyListeners();
  }

  /// Sauvegarde les favoris dans SharedPreferences
  Future<void> _sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    final chaines = _favoris.values
        .map((d) => jsonEncode(d.toJson()))
        .toList();
    await prefs.setStringList(_cle, chaines);
  }

  /// Bascule l'état favori (ajoute ou retire),
  /// prévient les écouteurs avec notifyListeners(),
  /// recopie sur le disque, et renvoie true si ajouté, false si retiré.
  bool basculer(Destination d) {
    final ajoute = _favoris.remove(d.id) == null;
    if (ajoute) _favoris[d.id] = d;
    _sauvegarder();
    notifyListeners();
    return ajoute;
  }
}
