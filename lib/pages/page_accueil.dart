import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/menu_drawer.dart';
import '../utils/routeur.dart';
import '../viewmodels/user_viewmodel.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  void initState() {
    super.initState();
    // Déclenche le chargement des données juste après la construction initiale
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().chargerUtilisateurs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Utilisateurs"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.chargerUtilisateurs(),
          ),
        ],
      ),
      drawer: const MenuDrawer(),
      body: _construireContenu(viewModel),
    );
  }

  Widget _construireContenu(UserViewModel viewModel) {
    // 1. État de chargement
    if (viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // 2. État d'erreur
    if (viewModel.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 50),
              const SizedBox(height: 10),
              Text(
                viewModel.errorMessage!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => viewModel.chargerUtilisateurs(),
                icon: const Icon(Icons.refresh),
                label: const Text("Réessayer"),
              ),
            ],
          ),
        ),
      );
    }

    // 3. État liste vide
    if (viewModel.users.isEmpty) {
      return const Center(
        child: Text("Aucun utilisateur trouvé."),
      );
    }

    // 4. Affichage de la liste des utilisateurs
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: viewModel.users.length,
      itemBuilder: (context, index) {
        final user = viewModel.users[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(user.avatarUrl),
            ),
            title: Text(
              user.name,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            subtitle: Text(user.email),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigation avec passage d'argument (l'objet UserModel)
              Navigator.pushNamed(
                context,
                Routeur.routeProfil,
                arguments: user,
              );
            },
          ),
        );
      },
    );
  }
}
