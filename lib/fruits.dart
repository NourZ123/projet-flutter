import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 1. LE MODÈLE DE DONNÉES
// -----------------------------------------------------------------------------
class Fruit {
  final String name;
  final double pricePerKg;
  final int remainingKg;
  final String image;
  final Color color;

  const Fruit({
    required this.name,
    required this.pricePerKg,
    required this.remainingKg,
    required this.image,
    required this.color,
  });
}

// -----------------------------------------------------------------------------
// 2. LA PAGE DES FRUITS
// -----------------------------------------------------------------------------
class FruitsScreen extends StatefulWidget {
  const FruitsScreen({super.key});

  @override
  State<FruitsScreen> createState() => _FruitsScreenState();
}

class _FruitsScreenState extends State<FruitsScreen> {
  final List<Fruit> panier = [];

  final List<Fruit> fruitsList = const [
    Fruit(
      name: 'framboises',
      pricePerKg: 4.5,
      remainingKg: 15,
      image: 'assets/images/framboises.webp',
      color: Colors.red,
    ),

    Fruit(
      name: 'Oranges Bio',
      pricePerKg: 6.2,
      remainingKg: 20,
      image: 'assets/images/oranges.jpg',
      color: Colors.orange,
    ),
    Fruit(
      name: 'mûres',
      pricePerKg: 16.5,
      remainingKg: 8,
      image: 'assets/images/mûres.webp',
      color: Colors.amber,
    ),
    Fruit(
      name: 'Fraises Bio',
      pricePerKg: 8.0,
      remainingKg: 5,
      image: 'assets/images/OIP (4).webp',
      color: Colors.pink,
    ),
  ];

  void _ajouterAuPanier(Fruit fruit) {
    setState(() {
      panier.add(fruit);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${fruit.name} ajouté au panier !'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fruits Bio 🍎'),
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
        itemCount: fruitsList.length,
        itemBuilder: (context, index) {
          final fruit = fruitsList[index];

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
                  Container(
                    width: 120,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: fruit.color.withValues(alpha: 0.15),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                      child: Image.asset(
                        fruit.image,
                        width: 120,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Informations + bouton à droite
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
                                fruit.name,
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
                                    '${fruit.pricePerKg.toStringAsFixed(3)} DT / Kg',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),

                                  Text(
                                    'Reste: ${fruit.remainingKg} Kg',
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
                              onPressed: () => _ajouterAuPanier(fruit),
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
