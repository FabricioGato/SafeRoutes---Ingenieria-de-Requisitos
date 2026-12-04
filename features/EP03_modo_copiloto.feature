# language: es
Característica: EP03 - Monitoreo Pasivo y Alertas Preventivas (Modo Copiloto)
  Como conductor urbano (taxista o chofer de transporte público)
  Quiero activar el Modo Copiloto en segundo plano para recibir advertencias sonoras hands-free
  Para anticiparme a esquinas e intersecciones con riesgo de bujiazo o asalto sin mirar la pantalla

  @US05 @CoreBusiness @Normal
  Escenario: US05-E1 Activación y permanencia del Modo Copiloto en segundo plano
    Dado que el conductor urbano tiene el GPS activo y la sesión iniciada
    Cuando activa el interruptor "Modo Copiloto" y bloquea la pantalla del teléfono
    Entonces el servicio de geofencing continúa monitoreando su trayectoria durante su turno sin intervención táctil

  @US05 @CoreBusiness @Excepcional
  Escenario: US05-E2 Intento de activar Modo Copiloto con GPS desactivado
    Dado que el conductor tiene desactivados los servicios de ubicación del dispositivo
    Cuando pulsa "Activar Modo Copiloto"
    Entonces el sistema no inicia el monitoreo
    Y muestra la alerta "Activa el GPS para iniciar el Modo Copiloto"

  @US06 @CoreBusiness @DataDriven
  Esquema del escenario: US06-E1 Emisión de advertencias sonoras hands-free según nivel de riesgo de intersección
    Dado que el conductor circula a 30 km/h en Modo Copiloto y se aproxima a 150 m de una intersección
    Cuando la intersección presenta nivel de semaforización "<nivel_riesgo>" con categoría "<tipo_incidente>"
    Entonces el sistema ejecuta la acción sonora "<accion_audio>" sin requerir interacción visual

    Ejemplos:
      | nivel_riesgo | tipo_incidente | accion_audio                                                   |
      | Rojo         | Bujiazo/Asalto | Emite voz: "Atencion: semaforo con reportes de bujiazo a 150 m"|
      | Ambar        | Falta de luz   | Emite tono preventivo suave de precaucion                      |
      | Verde        | Ninguno        | Silencio operativo (sin falsos positivos)                      |
