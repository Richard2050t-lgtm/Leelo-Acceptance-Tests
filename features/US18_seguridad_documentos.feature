# language: es
Característica: US18 - Privacidad y seguridad de documentos (no funcional)
  Como estudiante que trabaja (Diego)
  quiero que mis documentos solo puedan ser vistos por mí
  para proteger mi información académica y personal

  Antecedentes:
    Dado que existen los siguientes documentos:
      | documento         | propietario       |
      | Apunte - Sesión 6 | diego@correo.pe   |
      | Lectura semana 7  | valeria@correo.pe |

  Esquema del escenario: Acceso según el propietario
    Dado que el usuario "<usuario>" inició sesión
    Cuando intenta abrir el documento "<documento>"
    Entonces el sistema "<resultado>"

    Ejemplos:
      | usuario           | documento         | resultado                                |
      | diego@correo.pe   | Apunte - Sesión 6 | muestra el documento                     |
      | valeria@correo.pe | Apunte - Sesión 6 | muestra el mensaje "Acceso no autorizado" |
      | valeria@correo.pe | Lectura semana 7  | muestra el documento                     |

  Escenario: Transmisión cifrada
    Cuando el estudiante sube un documento
    Entonces la solicitud se envía al servidor mediante HTTPS

  Escenario: Sesión expirada (excepción)
    Dado que la sesión del estudiante lleva 30 días sin actividad
    Cuando intenta abrir un documento
    Entonces el sistema le pide iniciar sesión nuevamente
