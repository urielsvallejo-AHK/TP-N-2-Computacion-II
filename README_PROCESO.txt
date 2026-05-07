SISTEMA AHK BASE DE DATOS - DOCUMENTACIÓN DEL PROCESO
=====================================================

DESCRIPCIÓN:
Plataforma de monitoreo meteorológico en tiempo real para estaciones en Argentina.

TECNOLOGÍAS:
- Backend: PHP 8.x
- Base de Datos: MySQL
- Frontend: Bootstrap 5, Chart.js, Leaflet.js

PASO A PASO DEL DESARROLLO:

1. ESTRUCTURA DE DATOS:
Se diseñó la base de datos relacional para gestionar estaciones, sensores y mediciones. Se implementó una tabla con scroll para visualizar los datos sin romper el diseño.

2. MAPA Y TENDENCIAS:
Se integró Leaflet.js para geolocalizar las estaciones en un mapa interactivo con tema oscuro. Se añadieron gráficos de tendencia para ver la evolución de las variables.

3. TARJETAS DE RESUMEN:
Se implementaron cálculos automáticos en SQL para mostrar la Máxima, Mínima y Total de registros del día actual de forma destacada.

4. RESOLUCIÓN DEL ERROR DE DISEÑO (PDF):
Se detectó que al intentar generar el reporte, el diseño oscuro del dashboard se mezclaba con el reporte blanco.
Solución: Se separó el código en 'generar_reporte.php' y se configuró el botón con target="_blank" para abrir una pestaña independiente y limpia.

ESTRUCTURA DE ARCHIVOS:
- index.php: Dashboard principal.
- generar_reporte.php: Generador de reportes PDF.
- conexion.php: Conexión a la base de datos.
- guardar_medicion.php: Procesamiento de nuevos datos.

-----------------------------------------------------
AHK BASE DE DATOS - Inteligencia Meteorológica
