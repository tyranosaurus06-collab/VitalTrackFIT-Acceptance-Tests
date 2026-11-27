# language: es
Característica: EPIC 03 - Búsqueda, Filtro y Reserva de Gimnasios Accesibles
  Como adulto de 50 a 60 años con discapacidad motriz temporal
  Quiero filtrar, verificar y reservar turnos en gimnasios con infraestructura accesible
  Para realizar mi rehabilitación física sin barreras arquitectónicas

  Escenario: US09 - Filtrado simultáneo de gimnasios por infraestructura accesible
    Dado que el paciente "Carlos Mendoza" se encuentra en la pantalla "Buscar gimnasios accesibles"
    Y existen los siguientes gimnasios registrados en Lima Metropolitana:
      | nombre_gimnasio     | distrito   | rampas | ascensor_activo | bano_adaptado |
      | FitInclusive Center | San Isidro | Si     | Si              | Si            |
      | PowerGym Comercial  | Miraflores | No     | No              | No            |
      | RehabActive Club    | Surco      | Si     | No              | Si            |
    Cuando activa los filtros de accesibilidad "Rampas", "Ascensor activo" y "Baño adaptado"
    Entonces el sistema muestra únicamente el gimnasio "FitInclusive Center" en los resultados

  Esquema del escenario: US10 - Verificación en tiempo real de infraestructura en mapa interactivo
    Dado que el paciente visualiza el mapa interactivo de gimnasios accesibles
    Cuando selecciona el local "<gimnasio>" cuyo ascensor tiene estado "<estado_ascensor>"
    Entonces el sistema muestra el indicador "<estado_visual>" con el mensaje "<alerta>"

    Ejemplos:
      | gimnasio            | estado_ascensor  | estado_visual | alerta                                       |
      | FitInclusive Center | Operativo        | Verde         | Acceso verificado: Ascensor y rampa activos  |
      | RehabActive Club    | En mantenimiento | Rojo          | Alerta: Ascensor no disponible temporalmente |

  Escenario: US11 - Reserva de turno adaptado con aforo garantizado en primer piso
    Dado que el paciente ha seleccionado el gimnasio "FitInclusive Center"
    Y el local cuenta con disponibilidad en zona accesible:
      | fecha      | horario | zona        | cupos_disponibles |
      | 25/11/2026 | 09:00   | Primer Piso | 4                 |
    Cuando confirma la reserva para el horario "09:00"
    Entonces el sistema registra la cita con estado "Confirmada"
    Y muestra la reserva en la sección "Historial de citas" reduciendo el aforo a "3"

  Esquema del escenario: US12 - Reprogramación y cancelación flexible sin penalización
    Dado que el paciente tiene una reserva confirmada para las "10:00" en "FitInclusive Center"
    Cuando solicita cancelar el turno a las "<hora_solicitud>" por motivo "<motivo>"
    Entonces el sistema aplica penalización "<penalizacion>" y notifica al gimnasio la liberación del aforo

    Ejemplos:
      | hora_solicitud | motivo              | penalizacion |
      | 08:30          | Dolor articular     | No           |
      | 09:00          | Imprevisto de salud | No           |
