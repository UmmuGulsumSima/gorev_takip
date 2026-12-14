import 'package:flutter/material.dart';

class KategoriCipi extends StatelessWidget {
  const KategoriCipi({
    super.key,
    required this.etiket,
    required this.sayi,
    required this.renk,
    required this.secili,
    required this.onTap,
    this.ikon,
  });
  final String etiket;
  final int sayi;
  final Color renk;
  final bool secili;
  final VoidCallback onTap;
  final IconData? ikon;
  @override
  Widget build(BuildContext context) {
    final yaziRengi = secili ? Colors.white : renk;
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Material(
        color: secili ? renk : renk.withValues(alpha: 0.10),
        shape: StadiumBorder(
          side: BorderSide(color: secili ? renk : renk.withValues(alpha: 0.30)),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (ikon != null) ...[
                  Icon(ikon, size: 18, color: yaziRengi),
                  const SizedBox(width: 6),
                ],
                Text(
                  '$etiket ($sayi)',
                  style:
                      TextStyle(color: yaziRengi, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
