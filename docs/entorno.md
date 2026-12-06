
# Entorno de desarrollo - Mis Finanzas

## Herramientas utilizadas
- Flutter: 3.47.5
- Dart: 3.13.4
- Editor: Visual Studio Code
- Android Studio
- Emulador: Android 17 (API 37)
- Almacenamiento: Hive 2.2.3 y hive_flutter 1.1.0

## Configuración
Se instaló Flutter y Android Studio.
Se configuró el emulador Android.
Se solucionó un problema con Android NDK.
Se ejecutó la aplicación correctamente.

## Comprobaciones
- flutter doctor: No issues found.
- flutter devices: emulador detectado.
- flutter run: aplicación ejecutada correctamente.

## Equipo utilizado

- Sistema operativo: Windows 11
- Memoria RAM: 32 GB o más
- Plataforma de prueba: Android
- Dispositivo: Emulador Android 17 (API 37)

## Salida de flutter --version

```text
Flutter 3.47.5 • channel stable
Framework • revision 6a19cca564
Engine • revision af7e796e16
Tools • Dart 3.13.4 • DevTools 2.60.0
```

## Evidencias del funcionamiento

- [Aplicación ejecutada](capturas/M02.png)
- [Pruebas automatizadas](capturas/pruebas_automatizadas.png)
- [Persistencia de datos](capturas/M10_despues.png)
- [Funcionamiento sin internet](capturas/M11_sin_internet.png)

## Conexión a internet

Durante la preparación del proyecto se necesita internet
para descargar Flutter, las dependencias y las herramientas
de desarrollo.

Una vez instalada la aplicación, se puede utilizar sin
internet porque los datos se almacenan localmente con Hive.
```
