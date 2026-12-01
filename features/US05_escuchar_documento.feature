# language: es
Característica: US05 - Escuchar documento con voz natural
  Como estudiante que trabaja (Diego)
  quiero escuchar un documento con voz natural
  para avanzar mis lecturas en pausas o espacios libres

  Antecedentes:
    Dado que el estudiante tiene el documento procesado "Apunte - Sesión 6"

  Escenario: Reproducir el documento
    Cuando presiona "Escuchar"
    Entonces el sistema reproduce el texto en español con voz natural
    Y muestra la barra de progreso del audio

  Escenario: Pausar el audio
    Dado que el audio se está reproduciendo en el minuto 02:15
    Cuando el estudiante presiona "Pausa"
    Entonces el audio se detiene en el minuto 02:15

  Esquema del escenario: Avanzar o retroceder 15 segundos
    Dado que el audio está en el segundo <posicion_inicial>
    Cuando el estudiante presiona "<boton>"
    Entonces el audio continúa desde el segundo <posicion_final>

    Ejemplos:
      | posicion_inicial | boton | posicion_final |
      | 135              | +15   | 150            |
      | 135              | -15   | 120            |
      | 10               | -15   | 0              |

  Escenario: Sin conexión a internet (excepción)
    Dado que el estudiante no tiene conexión a internet
    Cuando presiona "Escuchar"
    Entonces el sistema muestra el mensaje "Necesitas conexión para generar el audio"
    Y el documento se conserva en el curso
