# language: es
Característica: EPIC 07 - Atributos de Calidad y Requisitos No Funcionales
  Como usuario adulto mayor de VitalTrackFIT
  Quiero contar con una interfaz accesible, rápida, segura y disponible
  Para gestionar mi rehabilitación de forma autónoma y confiable

  Escenario: US26 - Navegación en modo inclusivo y regla de máximo 3 pasos
    Dado que el usuario activa el "Modo Inclusivo" en la configuración de accesibilidad
    Cuando navega por los flujos principales de la aplicación:
      | flujo_principal               | pasos_ejecutados | tamano_fuente_min | contraste_alto |
      | Buscar y reservar gimnasio    | 3                | 18pt              | Activado       |
      | Solicitar transporte adaptado | 3                | 18pt              | Activado       |
    Entonces todas las tareas se completan en un máximo de 3 pasos con tipografía legible y alto contraste

  Esquema del escenario: US27 - Tiempo de respuesta del motor de búsqueda con IA
    Dado que existen "<cantidad_locales>" gimnasios registrados en la base de datos de Lima Metropolitana
    Cuando el usuario ejecuta una búsqueda filtrada por accesibilidad con IA
    Entonces el sistema devuelve los resultados en un tiempo menor a "3" segundos

    Ejemplos:
      | cantidad_locales |
      | 50               |
      | 200              |

  Escenario: US28 - Cifrado AES-256 y control de acceso de datos clínicos
    Dado que el paciente registra su diagnóstico médico en el cuestionario de triaje:
      | campo_clinico        | valor_ingresado                  |
      | diagnostico          | Post-quirúrgico ligamento rodilla|
      | nivel_autonomia      | Nivel 2: Asistencia con muletas  |
    Cuando la información se almacena en la base de datos
    Entonces los campos clínicos se guardan cifrados bajo el estándar "AES-256"
    Y el acceso queda bloqueado para roles no autorizados como "Conductor"

  Escenario: US29 - Disponibilidad operativa del servicio (Uptime 99.9%)
    Dado que la plataforma VitalTrackFIT opera en producción en horario continuo
    Cuando se evalúan las métricas de disponibilidad mensual del servicio:
      | servicio_critico         | disponibilidad_objetivo | estado_operativo |
      | API Búsqueda Gimnasios   | 99.9%                   | Activo           |
      | API Transporte Adaptado  | 99.9%                   | Activo           |
    Entonces el sistema cumple con el acuerdo de nivel de servicio (SLA) igual o superior al 99.9%
