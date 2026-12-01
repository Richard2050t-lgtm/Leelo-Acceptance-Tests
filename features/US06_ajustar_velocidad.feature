# language: es
Característica: US06 - Ajustar velocidad de lectura
  Como estudiante con dificultades de lectura (Valeria)
  quiero ajustar la velocidad de la lectura en voz alta
  para escucharla a mi propio ritmo

  Antecedentes:
    Dado que el audio de un documento se está reproduciendo a 1x

  Esquema del escenario: Cambiar la velocidad del audio
    Cuando el estudiante elige la velocidad "<velocidad>"
    Entonces el audio continúa a la velocidad "<velocidad>"

    Ejemplos:
      | velocidad |
      | 0,5x      |
      | 0,75x     |
      | 1,5x      |
      | 2x        |

  Escenario: La velocidad elegida se recuerda
    Dado que el estudiante eligió la velocidad "1,5x"
    Cuando reproduce otro documento
    Entonces el audio se reproduce a "1,5x"

  Escenario: Documento sin procesar (excepción)
    Dado que el documento todavía no tiene texto reconocido
    Cuando el estudiante intenta cambiar la velocidad
    Entonces el selector de velocidad aparece deshabilitado
    Y el sistema muestra el mensaje "Primero procesa el documento"
