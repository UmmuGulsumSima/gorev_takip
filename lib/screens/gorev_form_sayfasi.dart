import 'package:flutter/material.dart';
import '../models/gorev.dart';
import '../models/kategori.dart';
import '../routes/rotalar.dart';
import '../theme/uygulama_temasi.dart';
import '../utils/tarih_yardimcisi.dart';

class GorevFormSayfasi extends StatefulWidget {
  const GorevFormSayfasi({super.key, required this.argumanlar});
  final GorevFormArgumanlari argumanlar;
  @override
  State<GorevFormSayfasi> createState() => _GorevFormSayfasiState();
}

class _GorevFormSayfasiState extends State<GorevFormSayfasi> {
  final _formAnahtari = GlobalKey<FormState>();
  final _baslikKontrol = TextEditingController();
  final _aciklamaKontrol = TextEditingController();
  final _altGorevKontrol = TextEditingController();
  final _etiketKontrol = TextEditingController();
  late DateTime _tarih;
  TimeOfDay? _saat;
  late String _kategoriId;
  Oncelik _oncelik = Oncelik.orta;
  final List<AltGorev> _altGorevler = [];
  final Set<String> _etiketler = {};
  Gorev? get _duzenlenen => widget.argumanlar.duzenlenecek;
  bool get _duzenlemeModu => _duzenlenen != null;
  @override
  void initState() {
    super.initState();
    final g = _duzenlenen;
    if (g != null) {
      _baslikKontrol.text = g.baslik;
      _aciklamaKontrol.text = g.aciklama ?? '';
      _tarih = TarihYardimcisi.gunBasi(g.tarih);
      _saat = TarihYardimcisi.saatCoz(g.saat);
      _kategoriId = g.kategoriId;
      _oncelik = g.oncelik;
      _altGorevler.addAll(g.altGorevler);
      _etiketler.addAll(g.etiketler);
    } else {
      _tarih = TarihYardimcisi.gunBasi(DateTime.now());
      _kategoriId =
          widget.argumanlar.varsayilanKategoriId ?? Kategoriler.tumu.first.id;
    }
  }

  @override
  void dispose() {
    _baslikKontrol.dispose();
    _aciklamaKontrol.dispose();
    _altGorevKontrol.dispose();
    _etiketKontrol.dispose();
    super.dispose();
  }

  Future<void> _saatSec() async {
    final secilen = await showTimePicker(
      context: context,
      initialTime: _saat ?? TimeOfDay.now(),
      helpText: 'Hatırlatma saati seç',
      cancelText: 'Vazgeç',
      confirmText: 'Tamam',
      hourLabelText: 'Saat',
      minuteLabelText: 'Dakika',
      errorInvalidText: 'Geçerli bir saat gir',
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (!mounted || secilen == null) return;
    setState(() => _saat = secilen);
  }

  void _altGorevEkle() {
    final metin = _altGorevKontrol.text.trim();
    if (metin.isEmpty) return;
    setState(() {
      _altGorevler.add(AltGorev(baslik: metin));
      _altGorevKontrol.clear();
    });
  }

  void _etiketEkle() {
    final metin = _etiketKontrol.text.trim().replaceAll('#', '');
    if (metin.isEmpty) return;
    final eklendi = _etiketler.add(metin);
    if (!eklendi) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('"$metin" etiketi zaten ekli')));
    }
    setState(_etiketKontrol.clear);
  }

  void _kaydet() {
    if (!(_formAnahtari.currentState?.validate() ?? false)) return;
    final aciklama = _aciklamaKontrol.text.trim();
    final eski = _duzenlenen;
    final gorev = Gorev(
      id: eski?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      baslik: _baslikKontrol.text.trim(),
      aciklama: aciklama.isEmpty ? null : aciklama,
      kategoriId: _kategoriId,
      oncelik: _oncelik,
      tarih: _tarih,
      saat: _saat == null ? null : TarihYardimcisi.saatMetni(_saat!),
      tamamlandi: _altGorevler.isNotEmpty
          ? _altGorevler.every((a) => a.tamamlandi)
          : (eski?.tamamlandi ?? false),
      altGorevler: List.of(_altGorevler),
      etiketler: Set.of(_etiketler),
    );
    Navigator.pop<Gorev>(context, gorev);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_duzenlemeModu ? 'Görevi Düzenle' : 'Yeni Görev'),
      ),
      body: Form(
        key: _formAnahtari,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const _Etiket('Başlık'),
            TextFormField(
              controller: _baslikKontrol,
              textCapitalization: TextCapitalization.sentences,
              decoration:
                  const InputDecoration(hintText: 'Örn. Flutter ödevini bitir'),
              validator: (deger) {
                final metin = deger?.trim() ?? '';
                if (metin.isEmpty) return 'Lütfen bir başlık gir';
                if (metin.length < 3) return 'Başlık en az 3 karakter olmalı';
                return null;
              },
            ),
            const _Etiket('Açıklama (isteğe bağlı)'),
            TextFormField(
              controller: _aciklamaKontrol,
              minLines: 2,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                  hintText: 'Görevle ilgili kısa bir not'),
            ),
            const _Etiket('Tarih'),
            _tarihSeridi(),
            const _Etiket('Hatırlatma saati'),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _saatSec,
                  icon: const Icon(Icons.notifications_none_rounded),
                  label: Text(_saat == null
                      ? 'Saat ekle'
                      : TarihYardimcisi.saatMetni(_saat!)),
                ),
                if (_saat != null)
                  IconButton(
                    tooltip: 'Saati kaldır',
                    onPressed: () => setState(() => _saat = null),
                    icon: const Icon(Icons.close_rounded),
                  ),
              ],
            ),
            const _Etiket('Kategori'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in Kategoriler.tumu)
                  ChoiceChip(
                    label: Text(k.ad),
                    avatar: Icon(k.ikon, size: 18, color: k.renk),
                    selected: _kategoriId == k.id,
                    showCheckmark: false,
                    selectedColor: k.renk.withValues(alpha: 0.18),
                    side: BorderSide(
                        color: _kategoriId == k.id
                            ? k.renk
                            : UygulamaTemasi.cizgi),
                    onSelected: (_) => setState(() => _kategoriId = k.id),
                  ),
              ],
            ),
            const _Etiket('Öncelik'),
            Row(
              children: [
                for (final o in Oncelik.values)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          right: o == Oncelik.values.last ? 0 : 8),
                      child: _oncelikSecenegi(o),
                    ),
                  ),
              ],
            ),
            const _Etiket('Kontrol listesi'),
            TextField(
              controller: _altGorevKontrol,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _altGorevEkle(),
              decoration: InputDecoration(
                hintText: 'Alt görev ekle',
                suffixIcon: IconButton(
                  tooltip: 'Ekle',
                  icon: const Icon(Icons.add_circle_rounded,
                      color: UygulamaTemasi.birincil),
                  onPressed: _altGorevEkle,
                ),
              ),
            ),
            for (var i = 0; i < _altGorevler.length; i++)
              ListTile(
                contentPadding: const EdgeInsets.only(left: 4),
                leading: Icon(
                  _altGorevler[i].tamamlandi
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: _altGorevler[i].tamamlandi
                      ? UygulamaTemasi.basari
                      : UygulamaTemasi.soluk,
                ),
                title: Text(_altGorevler[i].baslik),
                trailing: IconButton(
                  tooltip: 'Kaldır',
                  icon: const Icon(Icons.remove_circle_outline_rounded),
                  onPressed: () => setState(() => _altGorevler.removeAt(i)),
                ),
              ),
            const _Etiket('Etiketler'),
            TextField(
              controller: _etiketKontrol,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _etiketEkle(),
              decoration: InputDecoration(
                hintText: 'Örn. toplantı',
                prefixText: '# ',
                suffixIcon: IconButton(
                  tooltip: 'Etiket ekle',
                  icon: const Icon(Icons.add_circle_rounded,
                      color: UygulamaTemasi.birincil),
                  onPressed: _etiketEkle,
                ),
              ),
            ),
            if (_etiketler.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final e in _etiketler)
                    InputChip(
                      label: Text('#$e'),
                      onDeleted: () => setState(() => _etiketler.remove(e)),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: UygulamaTemasi.gradyan,
              borderRadius: BorderRadius.circular(16),
            ),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
              ),
              onPressed: _kaydet,
              child: Text(
                  _duzenlemeModu ? 'Değişiklikleri Kaydet' : 'Görevi Oluştur'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tarihSeridi() {
    final bugun = TarihYardimcisi.gunBasi(DateTime.now());
    final baslangic = _tarih.isBefore(bugun) ? _tarih : bugun;
    final gunSayisi = TarihYardimcisi.gunFarki(baslangic, bugun) + 14;
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: gunSayisi,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final gun =
              DateTime(baslangic.year, baslangic.month, baslangic.day + i);
          final secili = TarihYardimcisi.ayniGun(gun, _tarih);
          final bugunMu = TarihYardimcisi.ayniGun(gun, bugun);
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => setState(() => _tarih = gun),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 58,
              decoration: BoxDecoration(
                gradient: secili ? UygulamaTemasi.gradyan : null,
                color: secili ? null : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: secili ? Colors.transparent : UygulamaTemasi.cizgi),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    bugunMu
                        ? 'Bugün'
                        : TarihYardimcisi.kisaGunler[gun.weekday - 1],
                    style: TextStyle(
                      fontSize: 12,
                      color: secili ? Colors.white : UygulamaTemasi.soluk,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${gun.day}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: secili ? Colors.white : UygulamaTemasi.yazi,
                    ),
                  ),
                  Text(
                    TarihYardimcisi.kisaAylar[gun.month - 1],
                    style: TextStyle(
                      fontSize: 11,
                      color: secili ? Colors.white70 : UygulamaTemasi.soluk,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _oncelikSecenegi(Oncelik o) {
    final secili = _oncelik == o;
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => setState(() => _oncelik = o),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: secili ? o.renk : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: o.renk),
        ),
        child: Text(
          o.etiket,
          style: TextStyle(
            color: secili ? Colors.white : o.renk,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _Etiket extends StatelessWidget {
  const _Etiket(this.metin);
  final String metin;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8),
      child: Text(
        metin,
        style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: UygulamaTemasi.yazi),
      ),
    );
  }
}
