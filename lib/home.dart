import 'package:flutter/material.dart';

import 'domain.dart';
import 'store.dart';
import 'movement_form.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.store});

  final FinanceStore store;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  // Cambiar el mes seleccionado
  void changeMonth(int value) {
    setState(() {
      selectedMonth = DateTime(selectedMonth.year, selectedMonth.month + value);
    });
  }

  // Abrir formulario para crear o editar movimientos
  Future<void> openForm([Movement? item]) async {
    final now = DateTime.now();

    final initialDate = monthKey(now) == monthKey(selectedMonth)
        ? now
        : selectedMonth;

    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => MovementForm(
          store: widget.store,
          item: item,
          initialDate: initialDate,
        ),
      ),
    );

    // Actualizar la pantalla al regresar
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // Obtener los movimientos del mes
    final movements = inMonth(widget.store.all, selectedMonth);

    // Calcular ingresos, gastos y balance
    final income = total(movements, 'ingreso');
    final expenses = total(movements, 'gasto');
    final balance = income - expenses;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Finanzas'), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Selector de mes
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => changeMonth(-1),
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                monthKey(selectedMonth),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => changeMonth(1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Resumen financiero
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text('Ingresos', style: TextStyle(fontSize: 16)),

                  Text(
                    money(income),
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text('Gastos', style: TextStyle(fontSize: 16)),

                  Text(
                    money(expenses),
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(height: 32),

                  const Text('Balance', style: TextStyle(fontSize: 18)),

                  Text(
                    money(balance),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: balance >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Título del historial
          const Text(
            'Movimientos del mes',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          // Mensaje cuando no hay movimientos
          if (movements.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No hay movimientos registrados')),
            ),

          // Mostrar los movimientos registrados
          ...movements.map(
            (movement) => Card(
              child: ListTile(
                onTap: () => openForm(movement),

                leading: Icon(
                  movement.type == 'ingreso'
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: movement.type == 'ingreso' ? Colors.green : Colors.red,
                ),

                title: Text(movement.category),

                subtitle: Text(
                  '${shortDate(movement.date)} - ${movement.note}',
                ),

                trailing: Text(
                  money(movement.cents),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: movement.type == 'ingreso'
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // Botón para agregar movimientos
      floatingActionButton: FloatingActionButton(
        onPressed: () => openForm(),
        tooltip: 'Nuevo movimiento',
        child: const Icon(Icons.add),
      ),
    );
  }
}
