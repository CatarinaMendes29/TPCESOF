import 'package:flutter/material.dart';

void main() {
  runApp(const AnimalApp());
}

class AnimalApp extends StatelessWidget {
  const AnimalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Animal Collection', home: const HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animal Collection')),
      body: Center(
        child: ElevatedButton.icon(
          key: const Key('btn_camera'),
          icon: const Icon(Icons.camera_alt),
          label: const Text('Tirar Foto'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AnimalDetailScreen()),
            );
          },
        ),
      ),
    );
  }
}

class AnimalDetailScreen extends StatefulWidget {
  const AnimalDetailScreen({super.key});

  @override
  State<AnimalDetailScreen> createState() => _AnimalDetailScreenState();
}

class _AnimalDetailScreenState extends State<AnimalDetailScreen> {
  bool _adicionado = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animal Identificado')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              key: const Key('foto_animal'),
              height: 200,
              color: Colors.grey[300],
              child: const Icon(Icons.pets, size: 80, color: Colors.brown),
            ),
            const SizedBox(height: 24),
            const Text(
              'Gato Doméstico',
              key: Key('nome_animal'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Espécie: Felis catus\nUm dos animais domésticos mais populares do mundo.',
              key: Key('detalhes_animal'),
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              key: const Key('btn_adicionar'),
              onPressed: _adicionado
                  ? null
                  : () => setState(() => _adicionado = true),
              child: Text(_adicionado ? 'Adicionado ✓' : 'Adicionar à Coleção'),
            ),
          ],
        ),
      ),
    );
  }
}
