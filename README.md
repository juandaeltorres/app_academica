<p align="center">
  <img src="assets/icono/icono.png" alt="Logo de La U" width="120">
</p>

<h1 align="center">La U: asistente académico</h1>

<p align="center">
  App móvil para organizar la vida universitaria: notas, promedios, proyección de notas, horario, tareas, agenda con recordatorios y avance en el pensum.<br>
  Hecha en Flutter, funciona sin internet y guarda todo en el celular.
</p>

---

## Estado

| | |
|---|---|
| **Versión** | 1.0.0 (en desarrollo, uso personal) |
| **Plataforma** | Android (Flutter permite iOS más adelante) |
| **Requisitos de la v1** | RF-01 a RF-08 implementados |
| **Pruebas** | 374 pruebas unitarias · `flutter analyze` sin avisos |
| **Base de datos** | Drift (SQLite), esquema 6 |
| **Siguiente** | Fase 6: publicación (sincronización, cuentas, otras universidades, tiendas) |

## Qué hace

La barra inferior tiene cinco destinos: **Hoy, Materias, Notas, Horario y Agenda**.

### Hoy
- Nombre de la carrera, periodo y fecha.
- Sección plegable **"Ver avance"**: promedio acumulado y del semestre, nivel académico y barra de avance por ciclo.
- Clases del día: las que ya pasaron en gris, la que está en curso o la siguiente resaltada, con "En X min".
- **Próximos 7 días**: tareas y evaluaciones pendientes, más un resumen de atrasadas y de notas sin registrar.
- Alerta de materias en riesgo, que abre la proyección de esa materia.

### Materias
- Semestres por periodo (ej. 2026-2), con uno activo.
- Crear y editar materias con docente, créditos, color, vínculo con el pensum y su horario.
- Cancelar (queda en el historial, fuera de promedios), cerrar con nota final y reabrir.
- Flujo **"Nuevo semestre"**: periodo, materias del pensum (pendientes y para repetir), materias fuera del pensum, docente y horario con aviso de choques, y un resumen con el nivel resultante.

### Notas
- Tabla plegable con todas las materias del semestre: acumulado, definitiva y estado.
- Evaluaciones con porcentaje, nota, fecha y hora opcionales.
- **Evaluaciones compuestas** (ej. "Seguimiento 30 %" formado por varios quices).
- Promedio del semestre ponderado por créditos y promedio acumulado de la carrera.

### Proyección de notas
- "¿Cuánto necesito en lo que falta para sacar X?", con resultado exacto teniendo en cuenta todos los redondeos.
- **Notas supuestas**: fijar notas hipotéticas en evaluaciones pendientes (también compuestas, por partes o enteras) y calcular el resto.
- Avisa cuando la meta no se alcanza o ya está asegurada.
- Proyectar varias materias a la vez.

### Horario
- Vista **Semana** y vista **Día**.
- Cada clase con su día, hora y salón; una materia puede tener varias.
- Los choques de horario advierten, no bloquean.

### Agenda
- **Lista**: atrasadas, notas por registrar, pendientes por día y hechas.
- **Calendario** (mes, dos semanas o semana) con puntos del color de cada materia.
- Tareas de tipo tarea, entrega, quiz u otro; las evaluaciones con fecha aparecen solas.
- **Recordatorios con notificaciones locales**: configuración global (por defecto, 1 día antes a las 19:00 y 1 hora antes) con excepción por evento (global, propios o sin avisos).

### Pensum y avance
- Pensum importado desde JSON y editable en la app.
- Estado de cada materia (aprobada, cursando, pendiente) calculado a partir del historial.
- Avance por ciclo, con soporte para ciclos propedéuticos (ej. Tecnología → Ingeniería).
- **Nivel académico** calculado con créditos aprobados y en curso frente a los créditos acumulados por nivel.
- Carga del historial previo desde la hoja de vida académica, con vista previa antes de guardar.

### Configuración
- Perfil local (nombre, institución, programa); no hay cuenta ni servidor.
- **Escala de notas configurable**: mínima, máxima, aprobatoria, decimales, modo de redondeo y si se redondean las notas intermedias.
- Recordatorios globales y estado de los permisos de notificaciones.

## Principios

1. **Local primero.** Todos los datos viven en el dispositivo; la nube es opcional y llega después.
2. **Nada fijo para una universidad.** Escala, nota aprobatoria, redondeo y pensum son configurables. El primer caso de uso es el ITM (0–5, aprueba con 3.0, un decimal, mitad hacia arriba).
3. **Cálculos exactos.** Las notas se calculan sin errores de punto flotante y aplicando el redondeo configurado en cada nivel.

## Tecnología

| Área | Paquete |
|---|---|
| Framework | [Flutter](https://flutter.dev) (Dart `^3.13.7`) |
| Estado | [`flutter_riverpod`](https://pub.dev/packages/flutter_riverpod) 3 |
| Base de datos | [`drift`](https://pub.dev/packages/drift) + `drift_flutter` (SQLite) |
| Calendario | [`table_calendar`](https://pub.dev/packages/table_calendar) |
| Fechas e idioma | `intl`, `flutter_localizations` (español) |
| Notificaciones | `flutter_local_notifications`, `timezone`, `flutter_timezone` |
| Ícono y pantalla de carga | `flutter_launcher_icons`, `flutter_native_splash` (desarrollo) |
| Generación de código | `build_runner`, `drift_dev` (desarrollo) |

## Estructura

```
lib/
├── main.dart            # Arranque: ensureInitialized + runApp (sin await)
├── datos/               # Base de datos Drift (tablas y migraciones)
├── dominio/             # Modelos y funciones puras: notas, redondeo, proyección,
│                        #   horario, agenda, avisos, pensum, avance, matrícula
├── estado/              # Providers de Riverpod
├── pantallas/           # Pantallas y widgets
└── servicios/           # Notificaciones locales

test/dominio/            # Pruebas unitarias de la lógica pura

assets/
├── pensums/             # Pensum del ITM en JSON
├── historial/           # Historial previo (hoja de vida) en JSON
├── icono/               # Logo y fuentes del ícono
└── carga/               # Glifo de la pantalla de carga
```

La lógica de cálculo vive en `lib/dominio/` como funciones puras, separada de la interfaz y de la base de datos. Eso es lo que cubren las pruebas.

## Cómo correrla

### Requisitos
- Flutter estable con Android SDK (`flutter doctor` en verde para Android).
- Un celular Android con depuración USB, o un emulador.

### Pasos

```bash
git clone https://github.com/juandaeltorres/app_academica.git
cd app_academica
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # solo si cambian las tablas de Drift
flutter run
```

### Comandos útiles

| Comando | Para qué |
|---|---|
| `flutter analyze` | Revisar el código |
| `flutter test` | Correr las pruebas unitarias |
| `dart run build_runner build --delete-conflicting-outputs` | Regenerar `base_datos.g.dart` tras cambiar tablas |
| `dart run flutter_launcher_icons` | Regenerar el ícono |
| `dart run flutter_native_splash:create` | Regenerar la pantalla de carga (luego revisar `values-v31` y `values-night-v31`) |
| `flutter run --release` | Ver el rendimiento real |

### Notas de Android
- Identificador: `com.juandavid.app_academica`.
- Usa *core library desugaring* para las notificaciones en versiones viejas de Android.
- En Android 13+ pide permiso de notificaciones; la opción "Avisos a la hora exacta" usa alarmas exactas.

## Formato del pensum

El pensum se carga desde un JSON en `assets/pensums/`. Cada materia lleva código, nombre, nivel, créditos, área, tipo (obligatoria, electiva, optativa, propedéutica), ciclo y horas. El archivo puede traer `prerrequisitos` y `correquisitos`, pero la app los ignora: no los verifica ni advierte por ellos.

## Datos personales

`assets/historial/historial-previo.json` contiene notas reales del autor y está en el repositorio porque es privado. **Antes de publicar el repositorio o la app hay que sacarlo** y reemplazarlo por una forma de importar el archivo de cada usuario.

## Hoja de ruta

- [x] Fase 0 — Requisitos, modelo de datos y decisiones
- [x] Fase 1 — Entorno y proyecto base
- [x] Fase 2 — Perfil, escala, semestres, materias, notas, promedios y proyección (2b: notas supuestas · 2c: pestaña Notas)
- [x] Fase 3 — Horario
- [x] Fase 4 — Tareas, agenda y notificaciones
- [x] Fase 5 — Pensum, historial previo, avance, nivel y matrícula
- [x] Marca, ajuste de Hoy y pantalla de carga
- [ ] Fase 6 — Publicación: sincronización y cuentas, configuración para otras universidades, importar archivos propios, tiendas

### Fuera de la v1
Cuentas en servidor y sincronización en la nube, importar notas desde el portal de la universidad, tareas que se repiten y prerrequisitos.

## Autor

**Juan David Torres Gómez** · Tecnología en Desarrollo de Software, ITM (Medellín).

Repositorio privado. Todos los derechos reservados.
