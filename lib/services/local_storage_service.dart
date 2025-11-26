import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo.dart';

class LocalStorageService {
  static const String keyFavorites = 'favorites_amiibo';

  Future<List<Amiibo>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final listString = prefs.getStringList(keyFavorites) ?? [];
    return listString
        .map((e) => Amiibo.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFavorites(List<Amiibo> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final listString = favorites.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(keyFavorites, listString);
  }
}
