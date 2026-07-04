# Tienda Virtual - Practico Anita

Proyecto desarrollado para la evaluación de Desarrollo de Aplicaciones Móviles utilizando **Flutter** y **Platzi Fake Store API**.

## 🚀 Características (Criterios de Evaluación)
- **CRUD Completo**: Implementación de Crear, Leer, Actualizar y Eliminar productos.
- **Arquitectura**: Patrón MVC (Model-View-Controller) utilizando el gestor de estado **Provider**.
- **Consumo REST**: Integración con servicios HTTP (GET, POST, PUT, DELETE).
- **UX/UI**: 
  - Navegación fluida entre pantallas.
  - Indicadores de carga (Loading widgets).
  - Manejo de errores de red con alertas al usuario.
  - Precios configurados en **Bolivianos (Bs)**.
  - Animaciones de transición (Hero Animations).

## 🛠️ Tecnologías utilizadas
- **Flutter SDK**
- **Dart**
- **Provider** (Gestión de estado)
- **HTTP** (Peticiones al servidor)

## 📋 Requisitos para ejecución
1. Tener instalado Flutter.
2. Ejecutar `flutter pub get` para descargar dependencias.
3. Conectar un dispositivo o emulador.
4. Ejecutar `flutter run`.

## 📌 Funcionalidades implementadas
1. **Listar**: Vista principal con scroll infinito y tarjetas de productos.
2. **Detalle**: Información extendida e imágenes del producto.
3. **Registro**: Formulario con validaciones para nuevos productos.
4. **Edición**: Capacidad de modificar títulos, precios y descripciones.
5. **Eliminación**: Acción protegida por un cuadro de diálogo de confirmación.
