import 'package:hive_flutter/hive_flutter.dart';

import 'domain.dart';

class FinanceStore {
  FinanceStore(this.movements, this.settings);

  final Box<dynamic> movements;
  final Box<dynamic> settings;

  // Obtener todos los movimientos
  List<Movement> get all =>
      movements.keys
          .map((key) => Movement.fromMap(key as int, movements.get(key) as Map))
          .toList()
        ..sort((a, b) {
          final byDate = b.date.compareTo(a.date);
          return byDate != 0 ? byDate : b.id!.compareTo(a.id!);
        });

  // Categorías disponibles
  List<String> get categories => List<String>.from(
    settings.get(
      'categories',
      defaultValue: <String>[
        'Alimentación',
        'Transporte',
        'Vivienda',
        'Salud',
        'Entretenimiento',
        'Salario',
        'Otros',
      ],
    ) as List,
  );

  // Agregar una categoría
  Future<void> addCategory(String name) async {
    final clean = name.trim();

    if (clean.isEmpty || clean.length > 40) {
      throw ArgumentError('Usa entre 1 y 40 caracteres.');
    }

    final current = categories;

    if (clean.toLowerCase() == 'todas') {
      throw ArgumentError('Todas es un nombre reservado.');
    }

    if (current.any((c) => c.toLowerCase() == clean.toLowerCase())) {
      throw ArgumentError('La categoría ya existe.');
    }

    await settings.put('categories', [...current, clean]);
  }

  // Crear o editar un movimiento
  Future<void> save(Movement item) async {
    if (!['ingreso', 'gasto'].contains(item.type) ||
        item.cents <= 0 ||
        !categories.contains(item.category)) {
      throw ArgumentError('Movimiento inválido.');
    }

    if (item.id == null) {
      await movements.add(item.toMap());
    } else {
      await movements.put(item.id, item.toMap());
    }
  }

  // Eliminar un movimiento
  Future<void> delete(int id) => movements.delete(id);

  // Consultar presupuesto mensual
  int budget(DateTime month) =>
      settings.get('budget:${monthKey(month)}', defaultValue: 0) as int;

  // Guardar presupuesto
  Future<void> saveBudget(DateTime month, int cents) async {
    if (cents <= 0) {
      throw ArgumentError('El presupuesto debe ser positivo.');
    }

    await settings.put('budget:${monthKey(month)}', cents);
  }

  // Eliminar presupuesto
  Future<void> removeBudget(DateTime month) =>
      settings.delete('budget:${monthKey(month)}');
}
