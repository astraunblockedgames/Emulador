# Perfil de rendimiento: Kirby: Triple Deluxe

Esta versión reconoce automáticamente las ediciones japonesa, estadounidense y europea/australiana de Kirby: Triple Deluxe por su Title ID.

## Ajustes aplicados

- **WebGL2 acelerado:** es el renderizador preferido de esta compilación. El selector Auto puede cambiar de motor si las mediciones de la GPU indican que el modo acelerado no rinde bien.
- **Resolución interna 1x:** selecciona la resolución nativa, el ajuste más rápido que permite el binario WebGL2 incluido.
- **CPU JIT en Auto:** permite ejecutar código ARM11 compilado a WebAssembly y conserva el watchdog que puede volver al intérprete si detecta problemas con el juego.
- **Compatibilidad por software:** si se usa el renderizador de software, activa el muestreo rápido 3x3, que reduce trabajo de CPU a costa de una imagen más borrosa.

## Cómo iniciarlo en Windows

Ejecuta `launch_kirby_vulkan.bat`. Abre el servidor local y Chrome con ANGLE/Vulkan en un perfil de navegador separado. Si Chrome o el controlador no funcionan bien con Vulkan, usa `launch_chrome_vulkan.bat` sin el perfil específico o abre la web con el Chrome habitual y deja el renderizador en Auto.

## Límite importante: menos de 1x

El selector de este motor solo expone escalas internas enteras de 1x a 4x. El código nativo del emulador (el árbol `azahar/` con el renderizador C++) no está incluido en este ZIP; solo se incluyen los archivos WebAssembly ya compilados y el frontend. Por tanto, esta modificación no puede añadir de forma fiable una escala 0,75x o 0,5x al renderizado 3D. Reducir el tamaño CSS del canvas no reduciría necesariamente el coste de renderizado interno y no se presenta como una optimización real. Para implementar subresolución real hay que conseguir el código fuente exacto usado para compilar estos binarios y modificar el renderizador nativo.

## Qué falta medir

El perfil es conservador y no promete un aumento de FPS sin mediciones con la ROM y el equipo concretos. Hay que comparar FPS del juego, porcentaje de velocidad, tiempos de GPU y estabilidad en la misma escena antes y después. Los cambios de resolución y CPU solo se aplican al título detectado.
