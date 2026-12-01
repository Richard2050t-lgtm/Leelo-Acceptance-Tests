# language: es
Característica: US04 - Ampliar tamaño de letra
  Como estudiante con baja visión (Valeria)
  quiero aumentar el tamaño de letra del texto convertido
  para leerlo sin forzar la vista

  Antecedentes:
    Dado que el estudiante está leyendo un documento al tamaño 100 %

  Esquema del escenario: Aumentar el tamaño de letra
    Cuando presiona el botón "A+" <veces> veces
    Entonces el texto se muestra al <tamano_final> %

    Ejemplos:
      | veces | tamano_final |
      | 1     | 125          |
      | 2     | 150          |
      | 4     | 200          |
      | 6     | 200          |

  Escenario: El tamaño elegido se mantiene en otros documentos
    Dado que el estudiante ajustó el tamaño de letra al 150 %
    Cuando abre otro documento del mismo curso
    Entonces el texto se muestra al 150 %

  Escenario: Tamaño máximo alcanzado (excepción)
    Dado que el texto ya se muestra al 200 %
    Cuando presiona el botón "A+"
    Entonces el texto se mantiene al 200 %
    Y el sistema muestra el mensaje "Tamaño máximo alcanzado"
