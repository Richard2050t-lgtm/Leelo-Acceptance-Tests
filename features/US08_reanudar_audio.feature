# language: es
Característica: US08 - Reanudar el audio donde se dejó
  Como estudiante que trabaja (Diego)
  quiero continuar el audio desde donde lo dejé
  para no perder mi avance cuando me interrumpen

  Escenario: Reanudar después de cerrar el documento
    Dado que el estudiante cerró "Apunte - Sesión 6" en la oración 14
    Cuando lo vuelve a abrir y presiona "Continuar"
    Entonces el audio sigue desde la oración 14

  Esquema del escenario: Porcentaje de avance en la lista del curso
    Dado que el documento "<documento>" tiene <total> oraciones
    Y el estudiante escuchó <escuchadas> oraciones
    Cuando abre la lista del curso
    Entonces el documento muestra un avance de <avance> %

    Ejemplos:
      | documento         | total | escuchadas | avance |
      | Apunte - Sesión 6 | 40    | 14         | 35     |
      | Lectura semana 7  | 120   | 120        | 100    |
      | Separata OCR      | 50    | 0          | 0      |

  Escenario: Documento editado después de pausar (excepción)
    Dado que el estudiante pausó "Apunte - Sesión 6" en el párrafo 4
    Y corrigió el texto del documento
    Cuando presiona "Continuar"
    Entonces el audio continúa desde el inicio del párrafo 4
