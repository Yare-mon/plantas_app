# Mi Jardín 
## ☁️ Versión 3.0: API y base de datos

En esta versión la app dejó de guardar todo en el teléfono y ahora **consume una API REST** conectada a una **base de datos en la nube** con [Supabase](https://supabase.com) (PostgreSQL).

### ¿Qué cambió?
- **Plantas desde la API:** las 12 plantas ya no se leen de `plantas.json`, sino de la tabla `plantas` con peticiones GET.
- **Login real en la nube:** registro e inicio de sesión con **Supabase Auth**. La misma cuenta funciona en cualquier teléfono.
- **Favoritas por usuaria:** se guardan en la tabla `favoritos`. Cada cuenta ve solo las suyas.
- **Seguridad con RLS (Row Level Security):** cualquiera puede leer el catálogo, pero cada usuaria solo puede ver, agregar y borrar **sus** favoritas.
- **Estados de conexión:** si no hay internet, aparece un mensaje con el botón **Reintentar**. También se puede jalar la lista hacia abajo para recargar.
- **Errores en español:** correo ya registrado, contraseña incorrecta, contraseña débil y sin conexión.

### Base de datos
| Tabla | Para qué sirve |
|---|---|
| `plantas` | Catálogo de las 12 plantas mexicanas |
| `favoritos` | Relación usuaria ↔ planta (`usuario_id`, `planta_id`) |
| `auth.users` | Cuentas de usuario (la administra Supabase) |

### Ejemplo de la API
GET https://aovhemscjojztnvtbejt.supabase.co/rest/v1/plantas?select=id,nombre,categoria
GET .../rest/v1/plantas?categoria=eq.Suculentas

### Paquete nuevo
- `supabase_flutter`

### ¿Qué se queda en el teléfono?
Con `shared_preferences` solo se guardan el **tema** (claro u oscuro), si se **mantiene la sesión** y la **última planta vista**.
## 🆕 Versión 2.0

En esta versión agregamos:

- **Login y registro:** el usuario crea su cuenta y puede elegir "Mantener sesión".
- **Contexto con Provider:** tres providers (`AuthProvider`, `TemaProvider` y `FavoritosProvider`) comparten la información entre pantallas.
- **Modo claro y oscuro:** se cambia desde el Inicio o desde el Perfil.
- **Persistencia:** con `shared_preferences` se guardan el usuario, la sesión, el tema, las favoritas y la última planta vista.
- **Estados:** la app muestra estados de verificando, cargando, con sesión, sin sesión y error.
- **Plantas mexicanas:** el catálogo ahora tiene 12 plantas comunes en México (Nochebuena, Cempasúchil, Dalia, Sábila, Nopal, entre otras).

### Nuevas pantallas
- Login
- Registro
- Mi perfil
- Mis favoritas

### Paquetes nuevos
- `provider`
- `shared_preferences`

### Autoras
- Yaretzy Montesinos López ([@Yare-mon](https://github.com/Yare-mon))
- Elisa Sánchez Coronel ([@elisa1223](https://github.com/elisa1223))

Catálogo de plantas de interior hecho en Flutter.
Proyecto de la Unidad 3 – Desarrollo de Aplicaciones Móviles.
Instituto Tecnológico de Tlaxiaco – Ingeniería en Sistemas Computacionales – Grupo 7 US.

## Integrantes
| Nombre | Usuario de GitHub |
|---|---|
| Yaretzy Montesinos López | Yare-mon |
| Elisa Sánchez Coronel | elisa1223 |

**Asesor:** Josue Israel Vasquéz Martínez

## ¿Qué hace la app?
Muestra un catálogo de 12 plantas leídas de un archivo JSON local
(`assets/data/plantas.json`). Se pueden ver todas las plantas, buscarlas por
nombre, filtrarlas por categoría y abrir el detalle de cada una con sus
cuidados, su nivel de dificultad y si es apta para mascotas.

## Arquitectura por capas
```
lib/
├── main.dart                → arranque de la app
├── core/                    → CAPA CORE: colores y tema
│   ├── app_colors.dart
│   └── app_theme.dart
├── data/                    → CAPA DE DATOS
│   ├── models/              → modelo Planta con factory fromJson
│   └── services/            → PlantaService, lee el JSON
└── presentation/            → CAPA DE PRESENTACIÓN
    ├── screens/             → 7 pantallas
    └── widgets/             → 14 widgets reutilizables
```

## Pantallas (7)
1. Inicio
2. Todas las plantas
3. Buscar plantas
4. Categorías
5. Plantas por categoría
6. Detalle de planta
7. Acerca de

La navegación se hace con `Navigator.push` y `Navigator.pop`.

## Widgets reutilizables (14)
| Widget | Para qué sirve |
|---|---|
| ImagenPlanta | Imagen remota con indicador de carga y error |
| EtiquetaDificultad | Etiqueta de color según la dificultad |
| BadgeMascotas | Indica si la planta es apta para mascotas |
| BotonMenu | Botón del menú de inicio |
| CategoriaTile | Cuadro de una categoría |
| TituloSeccion | Título de sección con línea de acento |
| ItemLista | Renglón con palomita para consejos |
| FilaCuidado | Fila con ícono, título y valor |
| MensajeCargando | Indicador mientras carga el FutureBuilder |
| MensajeError | Mensaje si falla la carga |
| PlantaCard | Tarjeta de una planta en las listas |
| ListaPlantas | Lista reutilizable que abre el detalle |
| BarraBusqueda | Campo de texto para buscar plantas |
| EstadoVacio | Mensaje cuando una búsqueda no tiene resultados |

## Datos (JSON)
- Archivo: `assets/data/plantas.json`, registrado en `pubspec.yaml`
- 12 plantas en 4 categorías: Interior, Suculentas, Colgantes y Con flor
- Se lee con `rootBundle.loadString` y `jsonDecode`
- Se convierte en objetos con `Planta.fromJson`
- Se muestra con `FutureBuilder` (estados de carga, error y datos)

## Flujo de trabajo con Git
- `main`: versión final y estable (protegida)
- `develop`: rama de integración (protegida)
- `feature/...`: una rama por funcionalidad, unida con Pull Request aprobado
- Cada Pull Request necesita la aprobación de la otra integrante

### Ramas de trabajo
| Rama | Responsable |
|---|---|
| feature/datos | Yaretzy Montesinos López |
| feature/tema | Elisa Sánchez Coronel |
| feature/widgets-visuales | Yaretzy Montesinos López |
| feature/widgets-texto | Elisa Sánchez Coronel |
| feature/pantalla-detalle | Yaretzy Montesinos López |
| feature/pantalla-acerca-de | Elisa Sánchez Coronel |
| feature/pantalla-lista | Yaretzy Montesinos López |
| feature/pantallas-categorias | Elisa Sánchez Coronel |
| feature/pantalla-inicio | Elisa Sánchez Coronel |
| docs/readme | Yaretzy Montesinos López |
| docs/conflictos | Yaretzy Montesinos López |
| feature/busqueda | Yaretzy Montesinos López |

### Conflictos de merge
Se provocaron y resolvieron 5 conflictos. El detalle está en
[CONFLICTOS.md](CONFLICTOS.md).

## Cómo ejecutar
1. Clonar el repositorio:
```
   git clone https://github.com/Yare-mon/plantas_app.git
```
2. Abrir la carpeta en VS Code
3. Descargar paquetes:
```
   flutter pub get
```
4. Elegir un emulador o teléfono y presionar **F5**

## Tecnologías
- Flutter y Dart
- Visual Studio Code
- Git y GitHub
- Android Emulator (Pixel 4)