# language: es
Característica: US16 - Rendimiento del OCR (no funcional)
  Como estudiante que trabaja (Diego)
  quiero que una página se convierta a texto en pocos segundos
  para no perder el poco tiempo que tengo

  Antecedentes:
    Dado que el estudiante tiene una conexión estable de al menos 5 Mbps

  Esquema del escenario: Tiempo máximo de procesamiento por página
    Cuando sube un documento de tipo "<tipo>" con <paginas> páginas
    Entonces cada página se procesa en un máximo de 10 segundos
    Y el documento completo se procesa en un máximo de <tiempo_max> segundos

    Ejemplos:
      | tipo           | paginas | tiempo_max |
      | Foto de apunte | 1       | 10         |
      | PDF escaneado  | 5       | 50         |
      | PDF escaneado  | 20      | 200        |

  Escenario: Barra de progreso por página
    Dado que el sistema procesa un PDF de 5 páginas
    Cuando termina la página 2
    Entonces la barra de progreso muestra "2 de 5 páginas"

  Escenario: Conexión lenta (excepción)
    Dado que la conexión del estudiante es inestable
    Cuando el procesamiento de una página supera los 30 segundos
    Entonces el sistema informa la demora
    Y ofrece la opción "Reintentar"
