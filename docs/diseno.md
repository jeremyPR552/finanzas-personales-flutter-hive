
# Diseño de Mis Finanzas

## Historias de usuario

1. Como usuario, quiero registrar mis ingresos y gastos
   para llevar un control de mi dinero.

2. Como usuario, quiero consultar mi historial
   para saber en qué he gastado.

3. Como usuario, quiero editar o eliminar movimientos
   para corregir errores.

4. Como usuario, quiero establecer un presupuesto mensual
   para controlar mis gastos.

5. Como usuario, quiero ver reportes por categoría
   para conocer dónde gasto más dinero.


## Bocetos de las pantallas

### 1. Inicio

```text
+--------------------------------+
|          Mis Finanzas          |
|       < Septiembre 2026 >      |
+--------------------------------+
| Ingresos:          $1,500.00   |
| Gastos:              $575.00   |
| Balance:             $925.00   |
+--------------------------------+
| Ultimos movimientos            |
| Salario            +$1,500.00  |
| Alimentacion          -$85.00  |
| Transporte            -$40.00  |
| Vivienda             -$450.00  |
|                          [+]   |
+--------------------------------+
| Inicio | Hist. | Pres. | Rep.  |
+--------------------------------+
```

### 2. Historial

```text
+--------------------------------+
|           Historial            |
|       < Septiembre 2026 >      |
+--------------------------------+
| Buscar: [__________________]  |
| Tipo:      [Todos          v]  |
| Categoria: [Todas          v]  |
+--------------------------------+
| Alimentacion          -$85.00  |
| Compra de supermercado         |
|          [Editar] [Eliminar]  |
|                                |
| Transporte            -$40.00  |
| Gasolina                       |
|          [Editar] [Eliminar]  |
|                          [+]   |
+--------------------------------+
| Inicio | Hist. | Pres. | Rep.  |
+--------------------------------+
```

### 3. Presupuesto

```text
+--------------------------------+
|          Presupuesto           |
|       < Septiembre 2026 >      |
+--------------------------------+
| Limite mensual:                |
| [ $600.00                  ]  |
|           [Guardar]            |
+--------------------------------+
| Gastado:             $575.00   |
| Disponible:           $25.00   |
|                                |
| [###################-] 95.8%   |
|                                |
| Aviso si supera el presupuesto |
+--------------------------------+
| Inicio | Hist. | Pres. | Rep.  |
+--------------------------------+
```

### 4. Reportes

```text
+--------------------------------+
|            Reportes            |
|       < Septiembre 2026 >      |
+--------------------------------+
| Gastos por categoria           |
|                                |
| Alimentacion    $85.00         |
| [###---------------] 14.8%    |
|                                |
| Transporte      $40.00         |
| [#-----------------] 7.0%     |
|                                |
| Vivienda       $450.00         |
| [##############----] 78.3%    |
+--------------------------------+
| Mes actual:         $575.00    |
| Mes anterior:        $30.00    |
| Diferencia:         $545.00    |
+--------------------------------+
| Inicio | Hist. | Pres. | Rep.  |
+--------------------------------+
```

### 5. Nuevo o editar movimiento

```text
+--------------------------------+
|        Nuevo movimiento        |
+--------------------------------+
| Tipo:                          |
| [Gasto                     v]  |
|                                |
| Cantidad en USD:               |
| [85.00                      ]  |
|                                |
| Categoria:                    |
| [Alimentacion              v]  |
| [Anadir categoria]             |
|                                |
| Fecha:                         |
| [05/09/2026                 ]  |
|                                |
| Descripcion:                   |
| [Compra de supermercado     ]  |
|                                |
|           [Guardar]            |
+--------------------------------+
```

## Descripcion del diseno

La aplicacion cuenta con cuatro secciones principales
y un formulario para registrar o editar movimientos.

El menu inferior permite navegar entre Inicio, Historial,
Presupuesto y Reportes. El selector de mes permite
consultar la informacion de diferentes meses y anos.

El diseno busca que la aplicacion sea sencilla de utilizar
y que el usuario pueda encontrar la informacion facilmente.

Los valores mostrados en los bocetos son datos ficticios
utilizados como ejemplo del funcionamiento de la aplicacion.
