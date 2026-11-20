import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Inicializar Hive
    await Hive.initFlutter();

    // Abrir las dos cajas de almacenamiento
    final movements = await Hive.openBox<dynamic>('movements_v1');

    final settings = await Hive.openBox<dynamic>('settings_v1');

    // Iniciar la aplicación
    runApp(FinanceApp(store: FinanceStore(movements, settings)));
  } catch (_) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No se pudieron abrir los datos locales. '
                'Cierra y vuelve a abrir la aplicación.',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key, required this.store});

  final FinanceStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mis Finanzas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),

      // Pantalla temporal de la Lección 3
      home: const Scaffold(body: Center(child: Text('Hive listo'))),
    );
  }
}
