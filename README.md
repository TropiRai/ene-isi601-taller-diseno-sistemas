# ENE ISI601 · Taller de Diseño de Sistemas

Evaluación Nacional de Especialidad (ENE) de la asignatura **ISI601 Taller de Diseño de Sistemas**, Instituto Profesional AIEP, 2026.

**Estudiante:** Raimundo Lisboa Pradenas · **Docente:** Juan Donoso Donoso

El trabajo resuelve cuatro casos, cada uno enfocado en una etapa distinta del diseño de un sistema de información.

| Tarea | Caso | Entregable | Ver |
|---|---|---|---|
| 1 | Minimarket "La Esquina" | Modelo de datos normalizado de 15 tablas (MySQL) | [Script SQL](tarea1-la-esquina/la_esquina.sql) · [Diagrama](tarea1-la-esquina/modelo_logico.png) |
| 2 | Bike Orange Tour | Requerimientos, Design Thinking y mockup móvil de 6 pantallas | [Prototipo](tarea2-bike-orange/index.html) |
| 3 | Holding Triple A | Controles GUI y prototipo web de asistencia y reportes | [Prototipo](tarea3-triple-a/index.html) |
| 4 | Restaurante Siglo XXI | Reglas de diseño, 5 roles, usuarios, seguridad y soporte | [Prototipo](tarea4-siglo-xxi/index.html) |

## Cómo ver los prototipos

Los prototipos son archivos HTML independientes, hechos con HTML, CSS y JavaScript sin librerías externas. Se pueden abrir de dos formas:

- **En línea:** desde la página del proyecto en GitHub Pages (enlace en la descripción del repositorio).
- **En el computador:** descargando el repositorio y abriendo cada `index.html` con doble clic.

### Accesos de demostración

- **Bike Orange:** elegir el perfil "turista" o "ciudadano" y presionar Ingresar. Cualquier correo sirve.
- **Triple A:** cualquier usuario y contraseña, eligiendo uno de los 3 perfiles (Directorio, Gerente o Administrador TI).
- **Siglo XXI:** botones de perfiles de demostración. La contraseña de todos es `Siglo21#`. Para ver el bloqueo de seguridad, se escribe mal la contraseña del usuario `jsoto` 3 veces.

## Estructura

```
tarea1-la-esquina/   Script SQL y diagrama lógico (MySQL Workbench)
tarea2-bike-orange/  Prototipo de Bike Orange Tour
tarea3-triple-a/     Prototipo del Holding Triple A
tarea4-siglo-xxi/    Prototipo del Restaurante Siglo XXI
capturas/            Capturas de pantalla de cada prototipo
```

## Herramientas

MySQL Server 8.0, MySQL Workbench 8.0, Visual Studio Code, HTML, CSS y JavaScript. Se utilizó un asistente de inteligencia artificial (Claude, de Anthropic) como apoyo en el análisis, la redacción y la generación de código. El estudiante dirigió, revisó y validó todo el trabajo.

Todos los datos de ejemplo (nombres, RUN y correos) son ficticios.
