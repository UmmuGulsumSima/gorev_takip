import 'package:flutter/material.dart';

void main() => runApp(const MerhabaUygulamasi());

class MerhabaUygulamasi extends StatelessWidget {
  const MerhabaUygulamasi({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SayacSayfasi(),
    );
  }
}

class SayacSayfasi extends StatefulWidget {
  const SayacSayfasi({super.key});
  @override
  State<SayacSayfasi> createState() => _SayacSayfasiState();
}

class _SayacSayfasiState extends State<SayacSayfasi> {
  int _sayac = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Merhaba Dünya')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Merhaba Dünya! 👋', style: TextStyle(fontSize: 28)),
            const SizedBox(height: 12),
            Text('Butona $_sayac kez bastın.'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _sayac++),
        child: const Icon(Icons.add),
      ),
    );
  }
}
