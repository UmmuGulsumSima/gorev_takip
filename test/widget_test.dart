import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:gorev_takip/data/gorev_deposu.dart';
import 'package:gorev_takip/main.dart';
import 'package:gorev_takip/models/gorev.dart';

Gorev _ornekGorev(String id,
        {bool tamamlandi = false, String kategori = 'is'}) =>
    Gorev(
      id: id,
      baslik: 'Görev $id',
      kategoriId: kategori,
      oncelik: Oncelik.orta,
      tarih: DateTime.now(),
      tamamlandi: tamamlandi,
    );
void main() {
  group('Gorev modeli', () {
    test('fromJson / toJson veriyi korur', () {
      final json = <String, dynamic>{
        'id': '42',
        'baslik': 'Kitap oku',
        'kategori': 'egitim',
        'oncelik': 'yuksek',
        'tarih': '2026-12-12',
        'saat': '21:30',
        'tamamlandi': false,
        'alt_gorevler': [
          {'baslik': '10 sayfa', 'tamamlandi': true},
          {'baslik': '10 sayfa daha', 'tamamlandi': false},
        ],
        'etiketler': ['kitap', 'kitap', 'akşam'],
      };
      final gorev = Gorev.fromJson(json);
      expect(gorev.baslik, 'Kitap oku');
      expect(gorev.oncelik, Oncelik.yuksek);
      expect(gorev.ilerleme, 0.5);
      expect(gorev.etiketler.length, 2);
      final tekrar = Gorev.fromJson(gorev.toJson());
      expect(tekrar.toJson(), gorev.toJson());
    });
    test('gun_farki ile tarih bugüne göre hesaplanır', () {
      final gorev =
          Gorev.fromJson({'id': 1, 'baslik': 'Yarın', 'gun_farki': 1});
      final yarin = DateTime.now().add(const Duration(days: 1));
      expect(gorev.tarih.day, yarin.day);
      expect(gorev.aciklama, isNull);
    });
  });
  group('GorevDeposu', () {
    test('durum değiştirme ve filtreleme', () {
      final depo = GorevDeposu()
        ..listeyiAyarla([
          _ornekGorev('1'),
          _ornekGorev('2', tamamlandi: true, kategori: 'spor')
        ]);
      expect(depo.filtrele(durum: DurumFiltresi.tamamlanan).length, 1);
      depo.durumDegistir('1');
      expect(depo.bul('1')!.tamamlandi, isTrue);
      expect(depo.filtrele(kategoriId: 'spor').single.id, '2');
      expect(depo.filtrele(arama: 'GÖREV 2').single.id, '2');
    });
  });
  testWidgets('Ana sayfa açılır ve görev işaretlenebilir', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final depo = GorevDeposu()..listeyiAyarla([_ornekGorev('1')]);
    await tester.pumpWidget(GorevTakipUygulamasi(depo: depo));
    await tester.pumpAndSettle();
    expect(find.text('Bugün'), findsWidgets);
    expect(find.text('Görev 1'), findsOneWidget);
    final durumButonu =
        find.byTooltip('Tamamlandı olarak işaretle');
    await tester.ensureVisible(durumButonu);
    await tester.tap(durumButonu);
    await tester.pumpAndSettle();
    expect(depo.bul('1')!.tamamlandi, isTrue);
  });
}
