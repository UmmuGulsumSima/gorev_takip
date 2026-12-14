import 'package:flutter/widgets.dart';
import 'gorev_deposu.dart';

class DepoKapsami extends InheritedNotifier<GorevDeposu> {
  const DepoKapsami({
    super.key,
    required GorevDeposu depo,
    required super.child,
  }) : super(notifier: depo);
  static GorevDeposu of(BuildContext context) {
    final kapsam = context.dependOnInheritedWidgetOfExactType<DepoKapsami>();
    assert(kapsam != null, 'Widget ağacında DepoKapsami bulunamadı.');
    return kapsam!.notifier!;
  }

  static GorevDeposu oku(BuildContext context) {
    final kapsam = context.getInheritedWidgetOfExactType<DepoKapsami>();
    assert(kapsam != null, 'Widget ağacında DepoKapsami bulunamadı.');
    return kapsam!.notifier!;
  }
}
