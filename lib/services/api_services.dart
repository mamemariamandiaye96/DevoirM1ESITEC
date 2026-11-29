import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  // Singleton Pattern 
  //le Singleton Pattern permet d'assurer l'unicité d'une instance de classe
  // Constructeur privé pour empêcher aux autres fichiers de faire "new ApiService()"
  ApiService._internal();
  static final ApiService _instance = ApiService._internal();// unique instance créée une seule fois en mémoire et conservée de manière statique
  factory ApiService() => _instance;

 final String _baseUrl = 'https://jsonplaceholder.typicode.com';


  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/users'));//Envoie la requête HTTP GET au serveur et met la fonction en pause (await) jusqu'à recevoir la réponse, sans bloquer l'interface utilisateur

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception('Erreur serveur : ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Impossible de charger les utilisateurs : $e');
    }
  }
}
