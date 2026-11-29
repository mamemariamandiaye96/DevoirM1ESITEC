import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_services.dart';

class UserViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();//C'est le cœur du pattern MVVM avec Provider


  List<UserModel> users = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> chargerUtilisateurs() async { // là avant d'appeler le serveur, je passe par  isLoading à true et efface d'éventuelles anciennes erreurs 
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      users = await _apiService.fetchUsers();
    } catch (e) {
      errorMessage = e.toString();
    } finally { //le bloc s'exécute dans tous les cas que cela échoue ou non
      isLoading = false;
      notifyListeners();
    }
  }
}
