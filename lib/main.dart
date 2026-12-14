import 'package:flutter/material.dart';
import 'data/depo_kapsami.dart';
import 'data/gorev_deposu.dart';
import 'routes/rotalar.dart';
import 'theme/uygulama_temasi.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GorevTakipUygulamasi());
}

class GorevTakipUygulamasi extends StatefulWidget {
  const GorevTakipUygulamasi({super.key, this.depo});
  final GorevDeposu? depo;
  @override
  State<GorevTakipUygulamasi> createState() => _GorevTakipUygulamasiState();
}

class _GorevTakipUygulamasiState extends State<GorevTakipUygulamasi> {
  late final GorevDeposu _depo;
  @override
  void initState() {
    super.initState();
    _depo = widget.depo ?? (GorevDeposu()..yukle());
  }

  @override
  void dispose() {
    if (widget.depo == null) _depo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DepoKapsami(
      depo: _depo,
      child: MaterialApp(
        title: 'Görev Takip',
        debugShowCheckedModeBanner: false,
        theme: UygulamaTemasi.acik,
        initialRoute: Rotalar.anaSayfa,
        onGenerateRoute: Rotalar.rotaOlustur,
      ),
    );
  }
}
