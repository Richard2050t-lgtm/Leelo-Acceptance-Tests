# language: es
Característica: US01 - Subir PDF escaneado
  Como estudiante que trabaja (Diego)
  quiero subir un PDF escaneado a la aplicación
  para obtener su contenido como texto legible

  Antecedentes:
    Dado que el estudiante inició sesión en Léelo
    Y está en la pantalla del curso "Ingeniería de Requisitos"

  Esquema del escenario: Carga de un archivo con formato y tamaño permitidos
    Cuando selecciona el archivo "<archivo>" de tipo "<formato>" y tamaño <tamano_mb> MB
    Y confirma la carga
    Entonces el sistema aplica OCR al archivo
    Y muestra el texto reconocido en la pantalla "Texto reconocido"

    Ejemplos:
      | archivo                 | formato | tamano_mb |
      | lectura_semana6.pdf     | PDF     | 4         |
      | separata_requisitos.pdf | PDF     | 18        |
      | pizarra_clase.jpg       | JPG     | 3         |

  Esquema del escenario: Carga rechazada por formato o tamaño
    Cuando selecciona el archivo "<archivo>" de tipo "<formato>" y tamaño <tamano_mb> MB
    Y confirma la carga
    Entonces el sistema muestra el mensaje "<mensaje>"
    Y no procesa el archivo

    Ejemplos:
      | archivo            | formato | tamano_mb | mensaje                            |
      | notas.docx         | DOCX    | 1         | Formato no permitido               |
      | video_clase.mp4    | MP4     | 50        | Formato no permitido               |
      | libro_completo.pdf | PDF     | 35        | El archivo supera el límite de 20 MB |            
