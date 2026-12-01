# language: es
Característica: US19 - Compatibilidad web y móvil (no funcional)
  Como estudiante con dificultades de lectura (Valeria)
  quiero usar Léelo en mi laptop y en mi celular
  para estudiar con el dispositivo que tenga a la mano

  Esquema del escenario: Diseño adaptable sin desplazamiento horizontal
    Dado que el estudiante abre Léelo en un "<dispositivo>" con ancho de <ancho_px> px
    Cuando carga la pantalla "Mis cursos"
    Entonces el contenido se adapta al ancho de la pantalla
    Y no aparece desplazamiento horizontal

    Ejemplos:
      | dispositivo     | ancho_px |
      | Celular Android | 360      |
      | iPhone          | 390      |
      | Tablet          | 768      |
      | Laptop          | 1366     |

  Escenario: Sincronización entre dispositivos
    Dado que el estudiante procesó "Apunte - Sesión 6" en su celular
    Cuando inicia sesión en su laptop
    Entonces ve "Apunte - Sesión 6" en el curso "Ingeniería de Requisitos"

  Escenario: Pérdida de conexión (excepción)
    Dado que el estudiante pierde la conexión mientras organiza sus documentos
    Cuando mueve un documento a otro curso
    Entonces el sistema muestra el mensaje "Sin conexión: los cambios se guardarán al reconectar"
