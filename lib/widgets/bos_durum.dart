import 'package:flutter/material.dart';
import '../theme/uygulama_temasi.dart';

class BosDurum extends StatelessWidget {
  const BosDurum({
    super.key,
    required this.baslik,
    this.aciklama,
  });
  final String baslik;
  final String? aciklama;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        children: [
          Image.asset('assets/images/bos_liste.png', width: 160, height: 160),
          const SizedBox(height: 16),
          Text(
            baslik,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          if (aciklama != null) ...[
            const SizedBox(height: 6),
            Text(
              aciklama!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: UygulamaTemasi.soluk),
            ),
          ],
        ],
      ),
    );
  }
}
