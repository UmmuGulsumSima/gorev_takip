import 'package:flutter/material.dart';
import '../utils/gorev_islemleri.dart';
import '../widgets/gradyan_fab.dart';
import 'bugun_sayfasi.dart';
import 'kategoriler_sayfasi.dart';
import 'raporlar_sayfasi.dart';

class AnaIskelet extends StatefulWidget {
  const AnaIskelet({super.key});
  @override
  State<AnaIskelet> createState() => _AnaIskeletState();
}

class _AnaIskeletState extends State<AnaIskelet> {
  int _seciliSekme = 0;
  static const List<Widget> _sayfalar = [
    BugunSayfasi(),
    KategorilerSayfasi(),
    RaporlarSayfasi(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _seciliSekme, children: _sayfalar),
      floatingActionButton: _seciliSekme == 2
          ? null
          : GradyanFab(onPressed: () => GorevIslemleri.yeniGorevEkle(context)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _seciliSekme,
        onDestinationSelected: (i) => setState(() => _seciliSekme = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline_rounded),
            selectedIcon: Icon(Icons.check_circle_rounded),
            label: 'Bugün',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Kategoriler',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Raporlar',
          ),
        ],
      ),
    );
  }
}
