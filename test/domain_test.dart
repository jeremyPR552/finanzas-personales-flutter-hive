import 'package:flutter_test/flutter_test.dart';
import 'package:finanzas_personales/domain.dart';

void main() {
  group('Pruebas de finanzas personales', () {
    test('Convierte cantidades a centavos', () {
      expect(parseCents('1500.00'), 150000);
      expect(parseCents('85.50'), 8550);
      expect(parseCents('12,35'), 1235);
      expect(parseCents('10'), 1000);
      expect(parseCents('0.01'), 1);
    });

    test('Rechaza cantidades invalidas', () {
      for (final value in ['', '0', '-10', '12.345', 'abc', '1,500.00']) {
        expect(parseCents(value), isNull);
      }
    });

    test('Formatea cantidades como dinero', () {
      expect(money(150000), '\$1500.00');
      expect(money(8550), '\$85.50');
      expect(money(-2500), '-\$25.00');
      expect(money(0), '\$0.00');
    });

    test('Genera correctamente el mes', () {
      expect(monthKey(DateTime(2026, 11, 19)), '2026-11');
      expect(monthKey(DateTime(2026, 1, 5)), '2026-01');
    });

    final movements = [
      Movement(
        type: 'ingreso',
        cents: 150000,
        category: 'Salario',
        date: DateTime(2026, 11, 19),
        note: 'Pago',
      ),
      Movement(
        type: 'gasto',
        cents: 8500,
        category: 'Alimentación',
        date: DateTime(2026, 11, 19),
        note: 'Compra',
      ),
      Movement(
        type: 'gasto',
        cents: 4000,
        category: 'Transporte',
        date: DateTime(2026, 11, 19),
        note: 'Gasolina',
      ),
      Movement(
        type: 'gasto',
        cents: 45000,
        category: 'Vivienda',
        date: DateTime(2026, 11, 19),
        note: 'Renta',
      ),
      Movement(
        type: 'gasto',
        cents: 3000,
        category: 'Transporte',
        date: DateTime(2026, 10, 19),
        note: 'Gasolina',
      ),
    ];

    test('Filtra movimientos por mes y año', () {
      expect(inMonth(movements, DateTime(2026, 11)).length, 4);
      expect(inMonth(movements, DateTime(2026, 10)).length, 1);
      expect(inMonth(movements, DateTime(2025, 11)), isEmpty);
    });

    test('Calcula ingresos, gastos y balance', () {
      final items = inMonth(movements, DateTime(2026, 11));

      final income = total(items, 'ingreso');
      final expenses = total(items, 'gasto');

      expect(income, 150000);
      expect(expenses, 57500);
      expect(income - expenses, 92500);
    });

    test('Agrupa gastos por categoria', () {
      final items = inMonth(movements, DateTime(2026, 11));

      final groups = expensesByCategory(items);

      expect(groups['Alimentación'], 8500);
      expect(groups['Transporte'], 4000);
      expect(groups['Vivienda'], 45000);
      expect(groups.containsKey('Salario'), isFalse);
    });

    test('Calcula porcentaje del presupuesto', () {
      final items = inMonth(movements, DateTime(2026, 11));

      const budget = 60000;
      final spent = total(items, 'gasto');

      expect(budget - spent, 2500);
      expect((spent / budget * 100).toStringAsFixed(1), '95.8');
    });

    test('Compara gastos con el mes anterior', () {
      final current = inMonth(movements, DateTime(2026, 11));
      final previous = inMonth(movements, DateTime(2026, 10));

      expect(total(previous, 'gasto'), 3000);
      expect(total(current, 'gasto') - total(previous, 'gasto'), 54500);
    });

    test('Convierte movimientos a mapas y los recupera', () {
      final original = movements.first;

      final recovered = Movement.fromMap(1, original.toMap());

      expect(recovered.id, 1);
      expect(recovered.type, original.type);
      expect(recovered.cents, original.cents);
      expect(recovered.category, original.category);
      expect(recovered.date, original.date);
      expect(recovered.note, original.note);
    });
  });
}
