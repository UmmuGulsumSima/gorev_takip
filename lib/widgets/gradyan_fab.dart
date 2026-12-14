import 'package:flutter/material.dart';
import '../theme/uygulama_temasi.dart';

class GradyanFab extends StatelessWidget {
  const GradyanFab(
      {super.key, required this.onPressed, this.ipucu = 'Yeni görev'});
  final VoidCallback onPressed;
  final String ipucu;
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: ipucu,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: UygulamaTemasi.gradyan,
          boxShadow: [
            BoxShadow(
              color: UygulamaTemasi.birincil.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 34),
          ),
        ),
      ),
    );
  }
}
