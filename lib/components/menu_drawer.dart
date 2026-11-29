import 'package:flutter/material.dart';
import '../utils/routeur.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Text(
              "Menu Principal",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Accueil (Utilisateurs)"),
            onTap: () {
              Navigator.pop(context); // Ferme le drawer
              Navigator.pushReplacementNamed(context, Routeur.routeInitiale); // <-- Corrigé ici
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text("Compteur"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, Routeur.routeCompteur);
            },
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text("Boutique"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, Routeur.routeBoutique);
            },
          ),
        ],
      ),
    );
  }
}
