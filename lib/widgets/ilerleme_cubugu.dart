import 'package:flutter/material.dart';
import '../theme/uygulama_temasi.dart';

class IlerlemeCubugu extends StatelessWidget {
  const IlerlemeCubugu({
    super.key,
    required this.oran,
    this.yukseklik = 10,
    this.renk,
  });
  final double oran;
  final double yukseklik;
  final Color? renk;
  @override
  Widget build(BuildContext context) {
    final yaricap = BorderRadius.circular(yukseklik);
    return Container(
      height: yukseklik,
      decoration: BoxDecoration(
        color: const Color(0xFFEDF0FA),
        borderRadius: yaricap,
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: oran.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        builder: (context, deger, _) {
          return Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: deger,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: yaricap,
                  color: renk,
                  gradient: renk == null ? UygulamaTemasi.gradyan : null,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
