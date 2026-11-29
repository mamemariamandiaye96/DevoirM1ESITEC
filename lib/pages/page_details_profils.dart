import 'package:flutter/material.dart';
import '../models/user_model.dart';

class PageDetailsProfils extends StatelessWidget {
  final UserModel user;

  const PageDetailsProfils({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            // Avatar circulaire avec bordure aux couleurs du thème
            CircleAvatar(
              radius: 65,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: CircleAvatar(
                radius: 61,
                backgroundImage: NetworkImage(user.avatarUrl),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              user.name,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            // Carte d'informations détaillées
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.badge,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: const Text("Identifiant"),
                      subtitle: Text("#${user.id}"),
                    ),
                    const Divider(),
                    ListTile(
                      leading: Icon(
                        Icons.email,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: const Text("Email"),
                      subtitle: Text(user.email),
                    ),
                    const Divider(),
                    ListTile(
                      leading: Icon(
                        Icons.phone,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: const Text("Téléphone"),
                      subtitle: Text(user.phone),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
