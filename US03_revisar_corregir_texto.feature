# language: es
Característica: US03 - Revisar y corregir texto reconocido
  Como estudiante con dificultades de lectura (Valeria)
  quiero revisar y corregir el texto reconocido
  para asegurarme de que el contenido sea correcto antes de estudiar

  Antecedentes:
    Dado que el sistema mostró el texto reconocido de un apunte

  Escenario: Guardar una corrección
    Cuando el estudiante cambia la palabra "rcquisito" por "requisito"
    Y presiona "Guardar"
    Entonces el documento conserva la palabra "requisito"

  Escenario: Resaltar palabras con baja confianza
    Dado que el OCR obtuvo los siguientes niveles de confianza:
      | palabra   | confianza |
      | requisito | 0.55      |
      | seguridad | 0.62      |
      | sistema   | 0.97      |
    Cuando se muestra el texto reconocido
    Entonces se resaltan las palabras "requisito" y "seguridad"
    Y no se resalta la palabra "sistema"

  Escenario: Texto vacío (excepción)
    Cuando el estudiante borra todo el texto del documento
    Y presiona "Guardar"
    Entonces el sistema muestra el mensaje "El documento no puede quedar vacío"
    Y no guarda el cambio
