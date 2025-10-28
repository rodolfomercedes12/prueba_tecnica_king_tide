# Character & Movies App

Una aplicación desarrollada en **Flutter**, utilizando **Clean Architecture** (Domain, Data, Presentation) y **MobX** para la gestión de estado.
La app permite listar, buscar y visualizar personajes de Futurama junto con una sección independiente de películas, obtenidas desde la API de OMDb.
Incluye pantallas de detalle con fuente personalizada.

## Capturas 

<p align="center">
  <img src="https://github.com/user-attachments/assets/0b3d4907-f056-4555-b256-c46042f10c3f" alt="Futurama Home" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/628db08d-0a7b-4d60-9b96-3dcaddb07106" alt="Futurama Filters" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/50176e73-d360-47d3-8a61-8bb017b4ac7a" alt="Futurama Details" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/cc2ac827-a56c-45a7-a6c2-024e06d8e30f" alt="Movies Home" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/2384420a-6f11-4463-aea2-78ea6c559b26" alt="Movies Details" width="250" height="500"/>
  
</p>



---

## Características principales

- **Sección Futurama**
  - Listado de personajes con imagen, nombre, especie y género.

  - Filtro por género (All, Male, Female).

  - Búsqueda en tiempo real por nombre.

  - Pantalla de detalle con diseño tipo SliverAppBar:

  - Información del personaje con fuente personalizada.

  - Listado de sayings.

  - Animación en los Cards.


  - **Sección Movies**
  - Listado de películas obtenidas desde la API pública OMDb.

  - Búsqueda en tiempo real por título.

  - Animación en los Cards.

  - Detalle de película con:

     Imagen del póster en grande.

     Información completa (título, año, género, plot, etc.).

     Visualización del rating con estrellas (1 a 10, incluyendo decimales).

     



---

## Arquitectura de la aplicación

La aplicación sigue el patrón Clean Architecture, asegurando mantenibilidad, escalabilidad y separación de responsabilidades:

- Domain
Contiene las entidades y casos de uso (usecases).


- Data
Incluye los data sources y los repositories, que implementan la lógica de obtención de datos desde APIs o almacenamiento local.

- Presentation
Contiene las páginas, widgets y los stores de MobX.
Aquí se maneja el estado y la UI de manera reactiva mediante Observer.

---


## Instalación y ejecución

# Clonar el repositorio
git clone https://github.com/rodolfomercedes12/prueba_tecnica_king_tide

# Moverse al directorio del proyecto
cd prueba_tecnica_king_tide

# Instalar dependencias (Ejecutar en la terminal)
flutter pub get

# Seleccionar un dispositivo físico o simulador

# Ejecutar la aplicación en modo debug (Ejecutar en la terminal)
flutter run

# Construir APK de release para Android (Ejecutar en la terminal)
flutter build apk --release

# O construir App Bundle (Ejecutar en la terminal)
flutter build appbundle --release

# Construir IPA para iOS (requiere macOS y Xcode)
flutter build ios --release
