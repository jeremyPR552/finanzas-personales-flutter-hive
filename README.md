# Mis Finanzas

## Información del proyecto

- Autor: Jeremy Gutiérrez
- Curso: Computación Móvil
- Universidad: Universidad Interamericana de Puerto Rico, Recinto de Arecibo
- Proyecto: Aplicación móvil de finanzas personales

## Descripción

Mis Finanzas es una aplicación móvil desarrollada con Flutter
y Dart que permite llevar un control de los ingresos y gastos
personales de una manera sencilla.

El propósito de la aplicación es ayudar al usuario a organizar
su dinero, establecer presupuestos mensuales y conocer en qué
categorías está gastando más.

La información se almacena localmente utilizando Hive, lo que
permite utilizar la aplicación sin conexión a internet.

## Funciones principales

- Registrar ingresos y gastos.
- Consultar el balance mensual.
- Editar movimientos existentes.
- Eliminar movimientos mediante confirmación.
- Buscar movimientos por descripción o categoría.
- Filtrar movimientos por tipo y categoría.
- Crear categorías personalizadas.
- Establecer presupuestos mensuales.
- Mostrar alertas cuando se supera el presupuesto.
- Consultar reportes de gastos por categoría.
- Comparar los gastos con el mes anterior.
- Consultar información de diferentes meses y años.
- Guardar información localmente con Hive.
- Funcionar sin conexión a internet.

## Reglas de negocio

- La moneda utilizada es el dólar estadounidense (USD).
- Las cantidades deben ser mayores que cero.
- Se permiten hasta dos decimales.
- El dinero se almacena como números enteros en centavos.
- Los ingresos aumentan el balance.
- Los gastos disminuyen el balance.
- Al editar un movimiento se conserva su identificador.
- Los movimientos se organizan por mes y año.
- No se permiten categorías duplicadas.
- Los presupuestos se establecen por mes.

## Tecnologías utilizadas

- Flutter
- Dart
- Hive
- Material Design
- Visual Studio Code
- Android Studio
- Git y GitHub

## Entorno de desarrollo

- Sistema operativo: Windows 11
- Plataforma probada: Android
- Dispositivo: Emulador Android
- Versión de Android: Android 17 (API 37)
- Versión de Flutter: 3.47.5
- Versión de Dart: 3.13.4

Más información: [Entorno de desarrollo](docs/entorno.md)

## Instalación y ejecución

Para ejecutar este proyecto se necesita tener Flutter,
Git y un dispositivo Android o emulador configurado.

### 1. Clonar el repositorio

```bash
git clone https://github.com/jeremyPR552/finanzas-personales-flutter-hive.git
```

### 2. Entrar a la carpeta del proyecto

```bash
cd finanzas-personales-flutter-hive
```

### 3. Instalar las dependencias

```bash
flutter pub get
```

### 4. Verificar los dispositivos disponibles

```bash
flutter devices
```

### 5. Ejecutar la aplicación

```bash
flutter run
```

## Estructura del proyecto

```text
finanzas_personales/
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   ├── domain.dart
│   ├── store.dart
│   ├── home.dart
│   └── movement_form.dart
├── test/
│   ├── domain_test.dart
│   ├── store_test.dart
│   └── widget_test.dart
├── docs/
│   ├── capturas/
│   ├── diseno.md
│   ├── entorno.md
│   ├── pruebas-manuales.md
│   └── reflexion.md
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

## Explicación de los archivos principales

| Archivo | Función |
|---|---|
| main.dart | Inicializa Hive y ejecuta la aplicación. |
| domain.dart | Contiene el modelo de datos, validaciones y cálculos financieros. |
| store.dart | Maneja el almacenamiento y las operaciones con Hive. |
| home.dart | Contiene las pantallas principales y la navegación. |
| movement_form.dart | Contiene el formulario para registrar y editar movimientos. |
| domain_test.dart | Comprueba las validaciones y los cálculos. |
| store_test.dart | Comprueba el almacenamiento y la persistencia. |
| widget_test.dart | Comprueba el funcionamiento de la interfaz. |

## Almacenamiento de datos

La aplicación utiliza dos cajas de Hive:

- Caja de movimientos: almacena los ingresos y gastos,
  incluyendo cantidad, categoría, fecha y descripción.
- Caja de configuración: almacena las categorías personalizadas
  y los presupuestos mensuales.

El uso de Hive permite recuperar la información después
de cerrar y volver a abrir la aplicación.

## Pruebas automatizadas

Para verificar el código se utilizó el siguiente comando:

```bash
flutter analyze
```

Resultado obtenido: No issues found.

Para ejecutar las pruebas automatizadas:

```bash
flutter test
```

Resultados obtenidos:

- Total de pruebas: 13
- Pruebas aprobadas: 13
- Pruebas fallidas: 0

![Pruebas automatizadas](docs/capturas/pruebas_automatizadas.png)

## Pruebas manuales

Se realizaron los 14 casos de pruebas manuales establecidos
en el documento del proyecto.

Los resultados, las evidencias y las verificaciones pendientes
se encuentran en el siguiente documento:

[Registro de pruebas manuales](docs/pruebas-manuales.md)

## Capturas de la aplicación

### Pantalla de inicio

![Inicio](docs/capturas/M02.png)

### Validación de cantidades

![Validación](docs/capturas/M03.png)

### Búsqueda de movimientos

![Búsqueda](docs/capturas/M06_busqueda.png)

### Filtro por categoría

![Categorías](docs/capturas/M06_categoria.png)

### Presupuesto mensual

![Presupuesto](docs/capturas/M08_presupuesto.png)

### Alerta de presupuesto superado

![Alerta](docs/capturas/M08_alerta.png)

### Persistencia de datos

![Persistencia](docs/capturas/M10_despues.png)

### Funcionamiento sin internet

![Modo avión](docs/capturas/M11_sin_internet.png)

### Formulario de movimientos

![Formulario](docs/capturas/M13.png)

### Reportes sin gastos

![Reportes](docs/capturas/M12.png)

## Limitaciones

- La aplicación utiliza solamente dólares estadounidenses.
- No cuenta con sincronización entre dispositivos.
- No incluye cuentas de usuario.
- No realiza copias de seguridad en la nube.
- La aplicación fue probada en Android mediante un emulador.
- No se ha comprobado su funcionamiento en iOS.

## Mejoras futuras

En el futuro me gustaría añadir un sistema de cuentas de
usuario, copias de seguridad en la nube y sincronización
entre dispositivos.

También sería interesante añadir más opciones de reportes,
metas de ahorro y exportación de movimientos.

## Documentación

- [Diseño de la aplicación](docs/diseno.md)
- [Entorno de desarrollo](docs/entorno.md)
- [Pruebas manuales](docs/pruebas-manuales.md)
- [Reflexión individual](docs/reflexion.md)
- [Capturas de evidencia](docs/capturas/)

## Créditos y referencias

Este proyecto fue desarrollado como parte del curso de
Computación Móvil, utilizando como referencia el tutorial
y el código proporcionado por el profesor.

También se utilizó ChatGPT como herramienta de apoyo para
comprender conceptos, resolver errores, modificar código,
preparar pruebas y organizar la documentación.

Recursos de referencia:

- Flutter: https://docs.flutter.dev/
- Dart: https://dart.dev/
- Hive: https://pub.dev/packages/hive
- Hive Flutter: https://pub.dev/packages/hive_flutter
- Git: https://git-scm.com/doc
- GitHub: https://docs.github.com/

## Video de presentación

Video de demostración del funcionamiento de Mis Finanzas.

- Duración: 7 minutos y 40 segundos.
- [Ver video de presentación](https://youtu.be/M-C-U-WHUfA)

## Versión de entrega

- Versión: v1.0.0
- [Repositorio de GitHub](https://github.com/jeremyPR552/finanzas-personales-flutter-hive)
- [Etiqueta v1.0.0](https://github.com/jeremyPR552/finanzas-personales-flutter-hive/tree/v1.0.0)

## Autor

Jeremy Gutiérrez

Universidad Interamericana de Puerto Rico
Recinto de Arecibo

2026
