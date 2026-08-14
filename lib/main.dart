import 'package:flutter/material.dart';
import 'fruits.dart';
import 'legumes.dart';
import 'epiceriefine.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BioBledi',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BioBledi 🌿'),
        backgroundColor: Colors.green,
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.green),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.eco, size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'BioBledi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Nos Catégories Bio',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.apple, color: Colors.green),
              title: const Text('Fruits'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FruitsScreen()),
                );
              },
            ),

            // -----------------------------------------------------------------
            // LÉGUMES
            // -----------------------------------------------------------------
            ListTile(
              leading: const Icon(Icons.eco_outlined, color: Colors.green),
              title: const Text('Légumes'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LegumesScreen(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.storefront, color: Colors.green),
              title: const Text('Épicerie fine'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EpicerieScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/shutterstock_591453185.jpg',
              width: 200,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.store, size: 100, color: Colors.green);
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Bienvenue sur BioBledi ! 🌿\nOuvre le menu pour explorer.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
