# language: es
Característica: EPIC 04 - Coordinación y Monitoreo de Transporte Acondicionado
  Como usuario paciente con discapacidad motriz temporal
  Quiero programar unidades adaptadas, monitorear su llegada y contar con alertas de emergencia
  Para trasladarme de forma segura y autónoma hacia mi centro de entrenamiento

  Escenario: US13 - Programación de transporte acondicionado sincronizado con cita
    Dado que el paciente "Carlos Mendoza" se encuentra en la pantalla "Solicitar transporte adaptado"
    Cuando completa y confirma los datos del traslado:
      | direccion_recojo        | destino             | fecha      | hora  | asistencia_requerida |
      | Av. Javier Prado 1450   | FitInclusive Center | 25/11/2026 | 08:20 | Abordar con muletas  |
    Entonces el sistema registra la solicitud y muestra el código de reserva con los datos del conductor

  Esquema del escenario: US14 - Monitoreo GPS en tiempo real del traslado
    Dado que el paciente tiene un servicio de transporte adaptado en curso
    Cuando la unidad móvil se encuentra a "<distancia_metros>" metros del punto de recojo
    Entonces el mapa en vivo actualiza la posición GPS y envía la notificación "<notificacion>"

    Ejemplos:
      | distancia_metros | notificacion                                      |
      | 500              | Tu unidad adaptada está a 2 minutos de tu hogar   |
      | 0                | El conductor ha llegado al punto de recojo        |

  Escenario: US15 - Comunicación de requerimientos de asistencia física al conductor
    Dado que el paciente solicita un vehículo adaptado
    Cuando selecciona las siguientes opciones de asistencia física:
      | tipo_apoyo        | requiere_rampa_vehicular | espacio_maletera |
      | Silla de ruedas   | Si                       | Amplio           |
    Entonces el sistema guarda el requerimiento en la orden de servicio
    Y notifica al conductor asignado antes de iniciar el viaje

  Escenario: US16 - Activación de botón de pánico y alerta GPS en trayecto
    Dado que el paciente se encuentra en un traslado activo con ubicación GPS habilitada
    Y tiene configurados los siguientes contactos de emergencia:
      | nombre_contacto | parentesco | telefono  |
      | Ana Mendoza     | Hija       | 987654321 |
    Cuando mantiene presionado el "Botón de Emergencia" durante 3 segundos
    Entonces el sistema envía una alerta inmediata con las coordenadas GPS en tiempo real a "Ana Mendoza" y a la central de soporte
