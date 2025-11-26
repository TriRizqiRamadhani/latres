import 'package:flutter/material.dart';
import '../models/amiibo.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class AmiiboController extends ChangeNotifier {
  final ApiService apiService;
  final LocalStorageService localStorageService;

  AmiiboController({
    required this.apiService,
    required this.localStorageService,
  });

  List<Amiibo> _amiibos = [];
  List<Amiibo> get amiibos => _amiibos;

  List<Amiibo> _favorites = [];
  List<Amiibo> get favorites => _favorites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> init() async {
    await loadFavorites();
    await fetchAmiibos();
  }

  Future<void> fetchAmiibos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _amiibos = await apiService.getAllAmiibo();
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    _favorites = await localStorageService.getFavorites();
    notifyListeners();
  }

  bool isFavorite(Amiibo amiibo) {
    return _favorites.any((a) => a.id == amiibo.id);
  }

  Future<void> toggleFavorite(Amiibo amiibo) async {
    if (isFavorite(amiibo)) {
      _favorites.removeWhere((a) => a.id == amiibo.id);
    } else {
      _favorites.add(amiibo);
    }
    await localStorageService.saveFavorites(_favorites);
    notifyListeners();
  }

  Future<void> removeFavorite(Amiibo amiibo) async {
    _favorites.removeWhere((a) => a.id == amiibo.id);
    await localStorageService.saveFavorites(_favorites);
    notifyListeners();
  }
}
