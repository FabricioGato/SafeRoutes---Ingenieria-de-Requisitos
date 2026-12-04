# language: es
Característica: NFR - Validación de Requerimientos No Funcionales Obligatorios (NF01 - NF04)
  Como equipo de ingeniería y aseguramiento de calidad de SafeRoute
  Quiero verificar los atributos de usabilidad, rendimiento, disponibilidad y privacidad
  Para garantizar que la aplicación sea rápida, segura y conforme a la Ley N.° 29733

  @NF01 @Usabilidad @DataDriven
  Esquema del escenario: NF01-E1 Flujo de reporte en menos de 10 segundos y máximo 3 toques
    Dado que el peatón "<usuario_prueba>" inicia el cronómetro al pulsar el botón "Reportar"
    Cuando selecciona la categoría "<categoria>" y pulsa "Publicar Reporte" sin texto adicional
    Entonces el flujo completo se ejecuta en <toques> toques y en <tiempo_segundos> segundos (< 10.0 s)

    Ejemplos:
      | usuario_prueba | categoria            | toques | tiempo_segundos |
      | Peatón-01      | Robo/asalto          | 3      | 6.2             |
      | Peatón-02      | Falta de iluminacion | 3      | 5.8             |
      | Peatón-03      | Paradero inseguro    | 3      | 7.4             |
      | Peatón-04      | Calle deteriorada    | 3      | 6.9             |
      | Peatón-05      | Robo/asalto          | 3      | 8.1             |

  @NF02 @Performance @DataDriven
  Esquema del escenario: NF02-E1 Renderizado del mapa bajo red 4G en menos de 1.5 segundos
    Dado que el dispositivo opera bajo perfil de red "<perfil_red>" con <marcadores> marcadores en el cuadrante
    Cuando el usuario desplaza o realiza zoom sobre el mapa interactivo
    Entonces el tiempo de consulta y renderizado es de <tiempo_respuesta_s> segundos
    Y el comportamiento de agrupación es "<estado_clustering>"

    Ejemplos:
      | perfil_red    | marcadores | tiempo_respuesta_s | estado_clustering        |
      | 4G Estandar   | 50         | 0.65               | Pines individuales       |
      | 4G Estandar   | 150        | 1.28               | Pines individuales       |
      | 4G Estres     | 300        | 2.40               | Agrupado en clusters     |
      | Red Lenta     | 80         | 0.30               | Carga desde cache local  |

  @NF03 @Disponibilidad @Normal
  Escenario: NF03-E1 Continuidad de alertas por voz en segundo plano y ante pérdida temporal de datos
    Dado que el conductor mantiene el Modo Copiloto activo durante un recorrido nocturno simulado de 4 horas
    Cuando ocurre una desconexión de datos móviles de 5 minutos al aproximarse a una esquina roja cacheada
    Entonces el servicio en segundo plano continúa activo
    Y reproduce la advertencia sonora utilizando la caché geoespacial local

  @NF04 @Privacidad @Seguridad @Excepcional
  Escenario: NF04-E1 Anonimización estricta en interfaz y payloads JSON (Ley N.° 29733)
    Dado que "usuario.a" (Ana Prueba, ana.prueba@test.saferoute.pe, 900000001) publica un reporte
    Cuando cualquier usuario o visitante consulta GET /reports o intenta forzar parámetros "?include=user":
      | campo_sensible | presente_en_ui | presente_en_json |
      | nombre         | No             | No               |
      | email          | No             | No               |
      | telefono       | No             | No               |
      | user_id        | No             | No               |
    Entonces la ficha pública muestra exclusivamente el pseudónimo "Vecino SafeRoute"
