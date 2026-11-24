import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Réglages de l'application, mémorisés sur l'appareil.
class ReglagesModel extends ChangeNotifier {
  static const _cle = 'sombre';
  bool _sombre = false;
  bool get sombre => _sombre;

  /// Charge le réglage de thème depuis SharedPreferences (false par défaut)
  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    _sombre = prefs.getBool(_cle) ?? false;
    notifyListeners();
  }

  /// Inverse le thème, sauvegarde sur l'appareil et notifie les écouteurs
  Future<void> basculerTheme() async {
    _sombre = !_sombre;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_cle, _sombre);
  }
}
