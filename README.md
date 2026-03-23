# Kiosco ADA - Frontend (Flutter) 🎓🤖

Repositorio oficial de la Interfaz Gráfica de Usuario (GUI) para el **Kiosco ADA (Asistente Digital Académica)**. Este proyecto está desarrollado en **Flutter** y está optimizado para funcionar en pantallas táctiles (como kioscos interactivos) ejecutándose nativamente en Linux (Raspberry Pi 5) o a través de navegadores web.

Este sistema forma parte del proyecto final para la materia de **Lenguajes y Autómatas II** del Instituto Tecnológico de Tijuana.

## 🚀 Características Principales

* **Interfaz Orientada a Kioscos:** Botones grandes, alto contraste y diseño "Dark Mode" con acentos en cian neón (`#0F172A` y `#06B6D4`) para minimizar los reflejos de pantalla y mejorar la legibilidad.
* **Simulación de Escucha Activa:** Animaciones fluidas que reaccionan al estado del micrófono, indicando al usuario visualmente cuándo la IA está capturando audio.
* **Teclado Virtual Inclusivo:** Módulo de teclado QWERTY desarrollado desde cero con teclas de tamaño maximizado (`AdaVirtualKeyboard`), evitando depender del teclado virtual del sistema operativo y garantizando accesibilidad para personas con discapacidades del habla.
* **Sistema Bilingüe:** Soporte visual integrado para cambiar entre Español (ES) e Inglés (EN) en tiempo real mediante un *switch* animado.
* **Visores Modales Interactivos:** Ventanas emergentes para navegar por los horarios de las distintas ingenierías, procedimientos administrativos, calendario académico y un mapa del campus con soporte para *Zoom* y arrastre (`InteractiveViewer`).

## 📁 Estructura del Código

El proyecto fue modularizado para mantener un código limpio y escalable. Todo el código fuente se encuentra en la carpeta `lib/`:

* `main.dart`: Archivo principal. Contiene la estructura de la aplicación, la cabecera (reloj en tiempo real y selector de idioma), el área de subtítulos y el botón interactivo principal.
* `teclado_virtual.dart`: Lógica y diseño del teclado táctil gigante accesible.
* `tramites_modal.dart`: Base de datos simulada y diseño de cuadrícula (Grid) para visualizar información sobre trámites administrativos y códigos QR.
* `horarios_modal.dart`: Estructura de navegación por carreras y el visor tipo "Carrusel" (`PageView`) para deslizar las imágenes de los horarios de clase.

## 🛠️ Instrucciones de Ejecución (Entorno de Desarrollo Web)

Debido a que el desarrollo se realiza en un servidor Linux (Ryzen) remoto sin interfaz gráfica (headless) mediante SSH, la aplicación se ejecuta y prueba levantando un servidor web local de Flutter.

### Requisitos previos
* Tener [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado en el servidor.
* Contar con las imágenes correspondientes en la carpeta `assets/` (mapa, calendario, códigos QR y subcarpetas de horarios).

### Pasos para levantar el proyecto

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/BrianTz79/ADA-Frontend.git](https://github.com/BrianTz79/ADA-Frontend.git)
   cd ADA-Frontend

2. **Descargar dependencias:**
   ```bash
   flutter pub get

3. **Limpiar caché (Opcional pero recomendado si agregaste imágenes nuevas):**
   ```bash
   flutter clean
   flutter pub get

4. **Ejecutar el Servidor Web de Desarrollo:**
   ***Ejecuta el siguiente comando para levantar la aplicación en el puerto 8080 de tu servidor:***
   ```bash
   flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080

6. **Visualizar la App:**
   * Si estás usando VS Code con Remote-SSH, la pestaña "Puertos" (Ports) detectará automáticamente el puerto 8080 y creará un túnel. Podrás abrir tu navegador en tu computadora local y entrar a: http://localhost:8080.
   * Para aplicar cambios en tiempo real mientras programas, presiona la tecla r (Hot Reload) en la terminal donde está corriendo el servidor. Para detenerlo, presiona q.

---
**Desarrollado por el equipo OuroCore**

* Andre Urrea
* Brian Tellez
