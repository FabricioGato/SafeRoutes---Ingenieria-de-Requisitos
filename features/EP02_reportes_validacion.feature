# language: es
Característica: EP02 - Sistema de Reportes Rápidos y Validación Comunitaria
  Como peatón o conductor miembro de la comunidad SafeRoute
  Quiero registrar incidentes georreferenciados en pocos toques y validar alertas de otros usuarios
  Para mantener información confiable y actualizada en tiempo real sobre riesgos urbanos

  @US03 @CoreBusiness @DataDriven
  Esquema del escenario: US03-E1 Registro exitoso de reporte por categoría válida
    Dado que el usuario "usuario.a" tiene sesión activa con GPS habilitado en (-12.1219, -77.0297)
    Cuando abre "Nuevo Reporte", selecciona "<categoria>", ingresa "<descripcion>" y pulsa "Publicar Reporte"
    Entonces el sistema almacena el incidente con estado "<estado_respuesta>"
    Y muestra la notificación "<mensaje_confirmacion>"

    Ejemplos:
      | categoria            | descripcion                                | estado_respuesta | mensaje_confirmacion        |
      | Falta de iluminacion | Poste apagado en Av. Larco cdra. 5         | Creado           | Reporte registrado con exito |
      | Robo/asalto          |                                            | Creado           | Reporte registrado con exito |
      | Calle deteriorada    | Vereda rota sin senalizacion nocturna      | Creado           | Reporte registrado con exito |
      | Paradero inseguro    | Paradero sin luz ni presencia de serenazgo | Creado           | Reporte registrado con exito |

  @US03 @CoreBusiness @Excepcional
  Escenario: US03-E2 Validación de campos obligatorios, límite de caracteres y permiso GPS
    Dado que el usuario se encuentra en el formulario "Nuevo Reporte"
    Cuando intenta publicar sin seleccionar categoría o con descripción mayor a 280 caracteres o sin GPS:
      | condicion_error           | mensaje_esperado                                         |
      | Sin categoria             | Debe seleccionar un tipo de riesgo para continuar        |
      | Descripcion 281 chars     | La descripcion no puede superar 280 caracteres           |
      | Permiso GPS denegado      | Activa la ubicacion para publicar tu reporte             |
    Entonces el sistema bloquea el almacenamiento en la base de datos en todos los casos

  @US04 @CoreBusiness @DataDriven
  Esquema del escenario: US04-E1 Transición de estados según umbral de votos netos (+3 / -3)
    Dado que existe un reporte ajeno con <confirmaciones> confirmaciones y <desacreditaciones> desacreditaciones previas
    Cuando un usuario habilitado emite un voto de tipo "<accion_voto>"
    Entonces los votos netos pasan a <votos_netos_final>
    Y el estado del incidente se actualiza a "<estado_final>"

    Ejemplos:
      | confirmaciones | desacreditaciones | accion_voto | votos_netos_final | estado_final                 |
      | 0              | 0                 | Confirmar   | 1                 | Pendiente de verificacion    |
      | 2              | 0                 | Confirmar   | 3                 | Verificado por la comunidad  |
      | 0              | 2                 | Desacreditar| -3                | Descartado                   |
      | 3              | 2                 | Confirmar   | 2                 | Pendiente de verificacion    |

  @US04 @CoreBusiness @Excepcional
  Escenario: US04-E2 Prevención de voto duplicado y autovalidación
    Dado que "usuario.a" es el autor del reporte "REP-101" y "usuario.b" ya lo confirmó previamente
    Cuando ambos intentan votar nuevamente sobre "REP-101":
      | actor     | accion              | mensaje_sistema                             |
      | usuario.a | Confirmar incidente | No puedes validar tu propio reporte         |
      | usuario.b | Confirmar incidente | Ya has validado este incidente anteriormente|
    Entonces los botones de votación permanecen deshabilitados y el contador no se altera
