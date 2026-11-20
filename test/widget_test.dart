import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:finanzas_personales/main.dart';
import 'package:finanzas_personales/store.dart';

void main() {
  testWidgets('La aplicación muestra Hive listo', (tester) async {
    final movements = await Hive.openBox<dynamic>('test_movements');

    final settings = await Hive.openBox<dynamic>('test_settings');

    await tester.pumpWidget(
      FinanceApp(store: FinanceStore(movements, settings)),
    );

    expect(find.text('Hive listo'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
