import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 1. MODÈLE DE DONNÉES
// -----------------------------------------------------------------------------
class ProduitEpicerie {
  final String name;
  final double price;
  final int remaining;
  final String image;
  final Color color;

  const ProduitEpicerie({
    required this.name,
    required this.price,
    required this.remaining,
    required this.image,
    required this.color,
  });
}

class EpicerieScreen extends StatefulWidget {
  const EpicerieScreen({super.key});

  @override
  State<EpicerieScreen> createState() => _EpicerieScreenState();
}

class _EpicerieScreenState extends State<EpicerieScreen> {
  final List<ProduitEpicerie> panier = [];

  final List<ProduitEpicerie> produitsList = const [
    ProduitEpicerie(
      name: 'Miel Bio',
      price: 18.5,
      remaining: 10,
      image: 'assets/images/1777233882_miel.webp',
      color: Colors.amber,
    ),
    ProduitEpicerie(
      name: 'Huile d\'olive Bio',
      price: 22.0,
      remaining: 15,
      image: 'assets/images/produit_1777144826_9107.webp',
      color: Colors.green,
    ),
    ProduitEpicerie(
      name: 'Confiture de fraise',
      price: 12.5,
      remaining: 20,
      image: 'assets/images/78830-339-2-scaled.jpg',
      color: Colors.brown,
    ),
    ProduitEpicerie(
      name: 'Camembert',
      price: 28.0,
      remaining: 8,
      image: 'assets/images/produit_1776961316_3827.webp',
      color: Colors.orange,
    ),
    ProduitEpicerie(
      name: 'Beurre',
      price: 28.0,
      remaining: 8,
      image: 'assets/images/1777234094_beurre.webp',
      color: Colors.orange,
    ),
    ProduitEpicerie(
      name: 'Caille',
      price: 28.0,
      remaining: 8,
      image: 'assets/images/1777159264_caille.jpg',
      color: Colors.orange,
    ),
    ProduitEpicerie(
      name: 'Lait de Chèvre',
      price: 28.0,
      remaining: 8,
      image: 'assets/images/1777223692_lait de chèvre.webp',
      color: Colors.orange,
    ),
  ];

  void _ajouterAuPanier(ProduitEpicerie produit) {
    setState(() {
      panier.add(produit);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${produit.name} ajouté au panier !'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Épicerie Fine 🫒'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Badge(
                label: Text('${panier.length}'),
                isLabelVisible: panier.isNotEmpty,
                child: const Icon(Icons.shopping_cart, size: 26),
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: produitsList.length,
        itemBuilder: (context, index) {
          final produit = produitsList[index];

          return Container(
            height: 140,
            margin: const EdgeInsets.only(bottom: 12.0),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  // ----------------------------------------------------------------
                  // IMAGE
                  // ----------------------------------------------------------------
                  Container(
                    width: 120,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: produit.color.withValues(alpha: 0.15),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                      child: Image.asset(
                        produit.image,
                        width: 120,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // ----------------------------------------------------------------
                  // INFORMATIONS + BOUTON
                  // ----------------------------------------------------------------
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                produit.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${produit.price.toStringAsFixed(3)} DT',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),

                                  Text(
                                    'Reste: ${produit.remaining}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () => _ajouterAuPanier(produit),
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                size: 16,
                              ),
                              label: const Text('Ajouter'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
