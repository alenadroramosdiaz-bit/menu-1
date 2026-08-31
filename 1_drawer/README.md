# Menú 1: Drawer

Ejemplo del **menú lateral deslizable (Drawer)** de Flutter, según la Guía de
Aprendizaje No. 1 (SENA - Análisis y Desarrollo de Software).

## Cómo ejecutar el proyecto

1. Descomprime el ZIP en una carpeta.
2. Abre una terminal dentro de esa carpeta y ejecuta:
   ```
   flutter create .
   ```
   Esto generará las carpetas de plataforma (android, ios, web, etc.) sin
   sobrescribir el `pubspec.yaml` ni el `lib/main.dart` que ya trae el proyecto.
3. Instala las dependencias:
   ```
   flutter pub get
   ```
4. Ejecuta la app:
   ```
   flutter run
   ```

## ¿Qué muestra este ejemplo?

- El widget `Drawer` dentro de un `Scaffold`.
- Flutter agrega automáticamente el ícono ☰ en el `AppBar` para abrirlo.
- Un encabezado con `UserAccountsDrawerHeader`.
- Varias opciones de navegación con `ListTile`, resaltando la opción activa.
- Cierre automático del Drawer al seleccionar una opción.
