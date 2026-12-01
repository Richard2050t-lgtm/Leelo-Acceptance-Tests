# language: es
Característica: US07 - Resaltar texto durante el audio
  Como estudiante con dificultades de lectura (Valeria)
  quiero que se resalte el texto mientras se escucha
  para seguir la lectura en pantalla y comprender mejor

  Antecedentes:
    Dado que el documento tiene las siguientes oraciones:
      | numero | oracion |
      | 1 | Los requisitos funcionales describen lo que hace el sistema. |
      | 2 | Un requisito no funcional define atributos de calidad. |
      | 3 | Las historias de usuario usan el formato Como, quiero, para. |

  Escenario: Resaltado sincronizado con el audio
    Cuando el audio está leyendo la oración 2
    Entonces se resalta en pantalla la oración 2
    Y las oraciones 1 y 3 no están resaltadas

  Escenario: Saltar a una oración
    Dado que el audio está leyendo la oración 1
    Cuando el estudiante toca la oración 3
    Entonces el audio continúa desde la oración 3

  Escenario: Texto sin signos de puntuación (excepción)
    Dado que el texto reconocido no tiene signos de puntuación
    Cuando se reproduce el audio
    Entonces el sistema resalta el texto por bloques de 20 palabras
