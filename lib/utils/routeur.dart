import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../pages/page_accueil.dart';
import '../pages/page_boutique.dart';
import '../pages/page_compteur.dart';
import '../pages/page_details_profils.dart';

abstract class Routeur {
  static const String routeInitiale = '/';
  static const String routeCompteur = '/compteur';
  static const String routeProfil = '/profil';
  static const String routeBoutique = '/boutique';

  static final Map<String, WidgetBuilder> routes = {
    routeInitiale: (context) => const PageAccueil(),
    routeCompteur: (context) => const PageCompteur(),
    routeBoutique: (context) => const PageBoutique(),
    routeProfil: (context) {
      final user = ModalRoute.of(context)!.settings.arguments as UserModel;
      return PageDetailsProfils(user: user);
    },
  };
}
