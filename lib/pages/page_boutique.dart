import 'package:flutter/material.dart';

import '../components/menu_drawer.dart';

class PageBoutique extends StatefulWidget {
  const PageBoutique({super.key});

  @override
  State<PageBoutique> createState() => _PageBoutiqueState();
}

class _PageBoutiqueState extends State<PageBoutique> {
  final PageController _pageController = PageController();
  int _pageActuelle = 0;

  // Données d'exemple pour le carrousel (URLs compatibles Flutter Web / CORS)
  final List<Map<String, String>> _bannieres = [
    {
      'titre': 'Nouvelle Collection',
      'sousTitre': 'Jusqu’à -30 % sur les nouveautés',
      'image': 'https://placehold.co',
    },
    {
      'titre': 'Offres Spéciales Tech',
      'sousTitre': 'Équipez-vous au meilleur prix',
      'image': 'https://placehold.co',
    },
    {
      'titre': 'Livraison Rapide',
      'sousTitre': 'Expédition sous 24h partout',
      'image': 'https://placehold.co',
    },
  ];

  // Données d'exemple pour la liste des produits (Vraies photos produits DummyJSON)
  final List<Map<String, dynamic>> _produits = [
    {
      'nom': 'Montre Connectée Pro',
      'prix': '45 000 FCFA',
      'image': 'https://dummyjson.com',
    },
    {
      'nom': 'Casque Audio Sans Fil',
      'prix': '30 000 FCFA',
      'image': 'https://dummyjson.com',
    },
    {
      'nom': 'Sac à Dos Urbain',
      'prix': '18 500 FCFA',
      'image': 'https://dummyjson.com\'s%20Handbag/thumbnail.png',
    },
    {
      'nom': 'Lunettes de Soleil',
      'prix': '12 000 FCFA',
      'image': 'https://dummyjson.com',
    },
    {
      'nom': 'Baskets Sport',
      'prix': '25 000 FCFA',
      'image': 'https://dummyjson.com',
    },
    {
      'nom': 'Appareil Photo Vintage',
      'prix': '85 000 FCFA',
      'image': 'https://dummyjson.com',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Boutique")),
      drawer: const MenuDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. ZONE CARROUSEL ---
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _bannieres.length,
                onPageChanged: (index) {
                  setState(() {
                    _pageActuelle = index;
                  });
                },
                itemBuilder: (context, index) {
                  final banniere = _bannieres[index];
                  return Container(
                    margin: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade800,
                      image: DecorationImage(
                        image: NetworkImage(banniere['image']!),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withValues(alpha: 0.4),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            banniere['titre']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            banniere['sousTitre']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Indicateurs de points sous le carrousel
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _bannieres.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _pageActuelle == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _pageActuelle == index
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            // --- 2. ZONE DÉFILANTE DES ARTICLES ---
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
              child: Text(
                "Articles populaires",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _produits.length,
              itemBuilder: (context, index) {
                final produit = _produits[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            produit['image'],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              produit['nom'],
                              style: Theme.of(context).textTheme.titleSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              produit['prix'],
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
