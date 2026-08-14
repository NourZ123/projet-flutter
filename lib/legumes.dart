import 'package:flutter/material.dart';

class Legume {
  final String name;
  final double pricePerKg;
  final int remainingKg;
  final String image;
  final Color color;

  const Legume({
    required this.name,
    required this.pricePerKg,
    required this.remainingKg,
    required this.image,
    required this.color,
  });
}

class LegumesScreen extends StatefulWidget {
  const LegumesScreen({super.key});

  @override
  State<LegumesScreen> createState() => _LegumesScreenState();
}

class _LegumesScreenState extends State<LegumesScreen> {
  final List<Legume> panier = [];

  final List<Legume> legumesList = const [
    Legume(
      name: 'Tomates cerises',
      pricePerKg: 3.5,
      remainingKg: 15,
      image: 'assets/images/417-thumb.png',
      color: Colors.red,
    ),
    Legume(
      name: 'Carottes Bio',
      pricePerKg: 2.8,
      remainingKg: 12,
      image: 'assets/images/shutterstock_591453185.jpg',
      color: Colors.orange,
    ),
    Legume(
      name: 'Pomme de terre',
      pricePerKg: 3.0,
      remainingKg: 10,
      image: 'assets/images/1777223617_pomme de terre.webp',
      color: Colors.green,
    ),
    Legume(
      name: 'Poireaux Bio',
      pricePerKg: 5.5,
      remainingKg: 8,
      image: 'assets/images/poireaux.webp',
      color: Colors.green,
    ),
    Legume(
      name: 'Sellerie',
      pricePerKg: 1.5,
      remainingKg: 8,
      image: 'assets/images/sellerie.webp',
      color: Colors.green,
    ),
    Legume(
      name: 'Piments Bio',
      pricePerKg: 5.5,
      remainingKg: 8,
      image: 'assets/images/piment.jpg',
      color: Colors.green,
    ),
  ];

  void _ajouterAuPanier(Legume legume) {
    setState(() {
      panier.add(legume);
    });

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${legume.name} ajouté au panier !'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Légumes Bio 🥕'),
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
        itemCount: legumesList.length,
        itemBuilder: (context, index) {
          final legume = legumesList[index];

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
                      color: legume.color.withValues(alpha: 0.15),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(15),
                      ),
                      child: Image.asset(
                        legume.image,
                        width: 120,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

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
                                legume.name,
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
                                    '${legume.pricePerKg.toStringAsFixed(3)} DT / Kg',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),

                                  Text(
                                    'Reste: ${legume.remainingKg} Kg',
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
                              onPressed: () => _ajouterAuPanier(legume),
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
