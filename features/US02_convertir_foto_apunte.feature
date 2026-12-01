# language: es
Característica: US02 - Convertir foto de apunte en texto
  Como estudiante con dificultades de lectura (Valeria)
  quiero tomar una foto de un apunte desde mi celular
  para convertirlo en texto sin pedir a nadie que me lo reenvíe

  Antecedentes:
    Dado que el estudiante abrió la cámara desde Léelo
    Y otorgó el permiso de uso de la cámara

  Escenario: Foto nítida convertida en texto
    Cuando toma una foto nítida de un apunte
    Entonces el sistema reconoce el texto de la imagen
    Y lo muestra listo para leer o escuchar

  Esquema del escenario: Validación de la nitidez de la foto
    Cuando toma una foto con <porcentaje_reconocido> % de texto reconocido
    Entonces el sistema "<resultado>"

    Ejemplos:
      | porcentaje_reconocido | resultado                                 |
      | 95                    | muestra el texto reconocido               |
      | 70                    | muestra el texto reconocido               |
      | 69                    | muestra el aviso "La foto no se ve clara" |
      | 40                    | muestra el aviso "La foto no se ve clara" |

  Escenario: Volver a tomar la foto
    Dado que el sistema mostró el aviso "La foto no se ve clara"
    Cuando el estudiante presiona "Volver a tomar foto"
    Entonces se abre nuevamente la cámara

  Escenario: Imagen elegida desde la galería (alterno)
    Dado que el estudiante ya tiene la foto del apunte en su celular
    Cuando la elige desde la galería
    Entonces el sistema aplica OCR igual que con una foto tomada en el momento
