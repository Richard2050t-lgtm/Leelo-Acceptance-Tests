# language: es
Característica: US17 - Accesibilidad de la interfaz (no funcional)
  Como estudiante con discapacidad visual (Valeria)
  quiero que la aplicación funcione con lectores de pantalla y tenga buen contraste
  para usarla de forma autónoma

  Esquema del escenario: Botones anunciados por el lector de pantalla
    Dado que el estudiante usa el lector de pantalla "<lector>"
    Cuando enfoca el botón "<boton>"
    Entonces el lector anuncia "<anuncio>"

    Ejemplos:
      | lector    | boton    | anuncio                         |
      | TalkBack  | +        | Agregar documento, botón        |
      | TalkBack  | Escuchar | Escuchar documento, botón       |
      | VoiceOver | Pausa    | Pausar audio, botón             |
      | VoiceOver | A+       | Aumentar tamaño de letra, botón |

  Esquema del escenario: Contraste mínimo del texto
    Dado que se revisa la pantalla "<pantalla>"
    Cuando se mide el contraste entre el texto y el fondo
    Entonces la relación de contraste es de al menos 4.5 a 1

    Ejemplos:
      | pantalla         |
      | Mis cursos       |
      | Texto reconocido |
      | Reproductor      |

  Escenario: Página con imagen sin texto (excepción)
    Dado que una página del documento solo contiene una imagen sin texto
    Cuando el lector de pantalla llega a esa página
    Entonces el lector anuncia "Imagen sin texto reconocido"
