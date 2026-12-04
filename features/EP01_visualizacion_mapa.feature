# language: es
Característica: EP01 - Visualización y Semaforización Dinámica del Mapa de Riesgo
  Como peatón o conductor urbano en Lima Metropolitana
  Quiero consultar un mapa georreferenciado semaforizado con filtros y sugerencias de desvío
  Para identificar vías iluminadas y seguras antes de ingresar a zonas críticas

  Antecedentes:
    Dado que la plataforma SafeRoute tiene cargados los siguientes incidentes vigentes alrededor de Parque Kennedy (-12.1219, -77.0297):
      | id_reporte | categoria            | distancia_km | votos_netos | estado                  |
      | REP-01     | Robo/asalto          | 0.2          | 4           | Verificado              |
      | REP-02     | Robo/asalto          | 0.8          | 1           | Pendiente verificacion  |
      | REP-03     | Robo/asalto          | 1.5          | 3           | Verificado              |
      | REP-04     | Falta de iluminacion | 0.4          | 2           | Pendiente verificacion  |
      | REP-05     | Falta de iluminacion | 1.2          | 0           | Pendiente verificacion  |
      | REP-06     | Calle deteriorada    | 1.0          | 1           | Pendiente verificacion  |
      | REP-07     | Calle deteriorada    | 1.7          | 0           | Pendiente verificacion  |
      | REP-08     | Paradero inseguro    | 1.9          | 2           | Pendiente verificacion  |
      | REP-09     | Robo/asalto          | 2.1          | 5           | Verificado              |
      | REP-10     | Paradero inseguro    | 3.5          | 3           | Verificado              |

  @US01 @CoreBusiness @Normal
  Escenario: US01-E1 Visualización inicial de incidentes dentro del radio de 2 km
    Dado que el usuario tiene los servicios de localización activados en (-12.1219, -77.0297)
    Cuando el usuario abre la vista principal "Mapa de Riesgo"
    Entonces el sistema centra el mapa en (-12.1219, -77.0297)
    Y dibuja exactamente 8 marcadores activos dentro del radio de 2.0 km
    Y excluye los reportes REP-09 y REP-10 ubicados fuera del radio permitido

  @US01 @CoreBusiness @DataDriven
  Esquema del escenario: US01-E2 Filtrado reactivo por categoría de incidente y semaforización
    Dado que el mapa muestra los 8 incidentes vigentes del cuadrante
    Cuando el usuario selecciona el filtro de categoría "<categoria_filtro>"
    Entonces el mapa mantiene visibles únicamente <cantidad_visible> marcadores
    Y asigna al tramo el color de semaforización "<color_tramo>" según la regla RN-05

    Ejemplos:
      | categoria_filtro     | cantidad_visible | color_tramo |
      | Todas las categorias | 8                | Rojo        |
      | Robo/asalto          | 3                | Rojo        |
      | Falta de iluminacion | 2                | Ambar       |
      | Calle deteriorada    | 2                | Ambar       |
      | Paradero inseguro    | 1                | Ambar       |

  @US01 @CoreBusiness @Excepcional
  Escenario: US01-E3 Carga del mapa sin permisos de geolocalización
    Dado que el usuario tiene denegado el permiso de ubicación en su dispositivo
    Cuando navega a la vista "Mapa de Riesgo"
    Entonces el sistema centra el mapa por defecto en la Plaza Mayor de Lima (-12.0464, -77.0300)
    Y muestra el mensaje preventivo "Activa tu ubicación para ver incidentes cerca de ti"

  @US02 @CoreBusiness @Normal
  Escenario: US02-E1 Sugerencia de desvío seguro al detectar zona roja verificada en la ruta
    Dado que el peatón traza una ruta a pie que cruza un tramo clasificado en "Rojo" con incidentes verificados
    Cuando el sistema evalúa las vías paralelas dentro de un radio de 500 m
    Entonces sugiere un desvío por una avenida iluminada clasificada en "Verde"
    Y muestra el tiempo adicional estimado de caminata

  @US02 @CoreBusiness @Excepcional
  Escenario: US02-E2 Exclusión de reportes descartados y ausencia de ruta alternativa
    Dado que un reporte previo alcanzó -3 votos netos y cambió a estado "Descartado"
    Y el usuario transita por un único corredor sin vías alternas fuera de zona roja
    Cuando consulta las alertas vigentes en su trayecto
    Entonces el reporte descartado no se renderiza en el mapa
    Y el sistema muestra "No hay una ruta alternativa más segura" junto con una advertencia preventiva
