
# Pruebas manuales - Mis Finanzas

## Información general

- Estudiante: Jeremy Gutiérrez
- Proyecto: Mis Finanzas
- Fecha de las pruebas: 5 de diciembre de 2026
- Sistema operativo de desarrollo: Windows 11
- Dispositivo de prueba: Emulador Android
- Sistema del dispositivo: Android 17 (API 37)
- Tecnología: Flutter y Dart
- Almacenamiento local: Hive

## Objetivo

El objetivo de estas pruebas es comprobar que las funciones
principales de la aplicación trabajan correctamente, que los
datos se mantienen guardados y que la aplicación funciona
sin necesidad de una conexión a internet.

## Resultados de las pruebas manuales

| ID | Prueba | Resultado esperado | Resultado obtenido | Estado | Fecha | Evidencia |
|---|---|---|---|---|---|---|
| M01 | Abrir instalación vacía | Mostrar ceros y mensajes claros sin errores. | Se seleccionó un mes vacío y se mostraron los valores en cero. Falta confirmar una instalación nueva. | Parcial | 05/12/2026 | [Captura](capturas/M01.png) |
| M02 | Registrar ingreso y gasto | Actualizar el historial y el resumen. | Los movimientos se registraron y los totales se actualizaron correctamente. | Aprobada | 05/12/2026 | [Captura](capturas/M02.png) |
| M03 | Introducir cantidades inválidas | Rechazar valores vacíos, cero, negativos, texto y más de dos decimales. | La aplicación rechazó las cantidades inválidas. | Aprobada | 05/12/2026 | [Captura](capturas/M03.png) |
| M04 | Editar un gasto | Actualizar el importe y los totales sin duplicar el movimiento. | El gasto se modificó correctamente sin crear otro registro. | Aprobada | 05/12/2026 | [Captura](capturas/M04.png) |
| M05 | Cancelar y confirmar eliminación | Conservar el movimiento al cancelar y eliminarlo al confirmar. | Ambas opciones funcionaron correctamente. | Aprobada | 05/12/2026 | [Cancelar](capturas/M05_cancelar.png), [Eliminar](capturas/M05_eliminar.png) |
| M06 | Filtrar por tipo, categoría y texto | Mostrar solamente los movimientos que coinciden con los filtros del mes. | Los filtros mostraron los movimientos correspondientes. | Aprobada | 05/12/2026 | [Búsqueda](capturas/M06_busqueda.png), [Tipo](capturas/M06_tipo.png), [Categoría](capturas/M06_categoria.png) |
| M07 | Añadir una categoría y repetir su nombre | Guardar la primera categoría y rechazar el duplicado. | Se creó la categoría Educación. Pendiente de revisar la evidencia del rechazo del duplicado. | Por verificar | 05/12/2026 | [Categoría](capturas/M07_categoria.png), [Validación](capturas/M07_validacion.png) |
| M08 | Definir y superar el presupuesto | Calcular el dinero disponible o el exceso y mostrar una alerta. | Se estableció un presupuesto de $100 y un gasto de $125. La aplicación mostró un exceso de $25 y un uso del 125%. | Aprobada | 05/12/2026 | [Presupuesto](capturas/M08_presupuesto.png), [Alerta](capturas/M08_alerta.png) |
| M09 | Cambiar de mes y año | No mezclar movimientos ni presupuestos. | Los movimientos se mostraron según el mes y año seleccionado. Falta confirmar la separación de presupuestos. | Parcial | 05/12/2026 | [Septiembre](capturas/M09_septiembre.png), [Octubre](capturas/M09_octubre.png), [Cambio de año](capturas/M09_cambio_anio.png) |
| M10 | Cerrar y volver a abrir la aplicación | Conservar los movimientos, categorías y presupuesto. | Los datos permanecieron guardados después de cerrar y volver a ejecutar la aplicación. | Aprobada | 05/12/2026 | [Antes](capturas/M10_antes.png), [Después](capturas/M10_despues.png) |
| M11 | Utilizar la aplicación en modo avión | Permitir consultar, crear, editar y eliminar sin internet. | Se realizó la prueba sin conexión a internet utilizando el modo avión del emulador. | Realizada | 05/12/2026 | [Captura](capturas/M11_sin_internet.png) |
| M12 | Consultar reportes sin gastos | Mostrar un estado vacío sin dividir entre cero. | Los reportes funcionaron sin gastos registrados y sin presentar errores. | Aprobada | 05/12/2026 | [Captura](capturas/M12.png) |
| M13 | Utilizar el formulario con el teclado abierto | Permitir desplazarse hasta el botón Guardar. | El formulario permitió desplazarse y guardar el movimiento con el teclado abierto. | Aprobada en el emulador utilizado | 05/12/2026 | [Captura](capturas/M13.png) |
| M14 | Crear y editar un movimiento con otra fecha | Mostrar el movimiento en el mes correspondiente. | Se registró un gasto de $75 en octubre y se cambió su fecha a noviembre. El movimiento cambió de mes sin duplicarse. | Aprobada | 05/12/2026 | [Antes](capturas/M14_antes.png), [Después](capturas/M14_despues.png) |

## Pruebas automatizadas

También se realizaron pruebas automatizadas para comprobar
la lógica de la aplicación, el almacenamiento de datos y
el funcionamiento de la interfaz.

- Total de pruebas ejecutadas: 13
- Pruebas aprobadas: 13
- Pruebas fallidas: 0

Comando utilizado:

```bash
flutter test
```

Evidencia: [Resultado de las pruebas automatizadas](capturas/pruebas_automatizadas.png)

## Comandos utilizados durante el desarrollo

```bash
flutter devices
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

## Conclusión

Las pruebas realizadas permitieron comprobar las funciones
principales de Mis Finanzas. La aplicación permite registrar,
editar y eliminar movimientos, utilizar filtros, crear categorías,
establecer presupuestos y consultar reportes.

También se comprobó que los datos permanecen guardados
al cerrar la aplicación y que esta puede funcionar sin internet
gracias al almacenamiento local con Hive.

Quedan pendientes algunas verificaciones específicas de las
pruebas manuales antes de cerrar la documentación final.
