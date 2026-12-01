# language: es
Característica: Rendimiento operativo del sistema
  Como personal de segregación
  Quiero que el sistema mantenga altos estándares de velocidad
  Para evitar cuellos de botella en la planta.

  @US08
  Esquema del escenario: Verificación del umbral de procesamiento de imagen
    Dado que la cámara captura un fotograma de un residuo sobre la faja
    Y la imagen ingresa al motor de análisis de visión
    Cuando se ejecuta la medición instrumentada desde la captura hasta la emisión del resultado al controlador
    Y el tiempo real registrado es <tiempo> milisegundos
    Entonces la medición se considera <resultado>

    Ejemplos:
      | tiempo | resultado                                  |
      | 180    | conforme: menor a 250 ms                   |
      | 220    | conforme: menor a 250 ms                   |
      | 249    | conforme: menor a 250 ms                   |
      | 250    | no conforme: alcanza el límite de 250 ms   |
      | 270    | no conforme: supera el límite de 250 ms    |

  @US08
  Esquema del escenario: Registro de log cuando la latencia alcanza o supera el umbral
    Dado que el módulo de visión recibe una imagen durante la operación
    Cuando la medición instrumentada registra una latencia de <tiempo> milisegundos
    Entonces el sistema <accion_log>
    Y la faja continúa operando sin detenerse

    Ejemplos:
      | tiempo | accion_log                                              |
      | 249    | no registra un evento de alta latencia en el log técnico |
      | 250    | registra un evento de alta latencia en el log técnico    |
      | 270    | registra un evento de alta latencia en el log técnico    |
      | 300    | registra un evento de alta latencia en el log técnico    |

  @US09
  Escenario: Restablecimiento automático de conexión de red
    Dado que la máquina opera en la línea de segregación
    Y ocurre una desconexión momentánea en el enlace de red local
    Cuando el servicio de red detecta el retorno de la señal
    Y valida la disponibilidad del servidor
    Entonces el software restablece la sesión sin requerir reinicio manual

  @US09
  Esquema del escenario: Registro del tiempo de reconexión ante el retorno de la red
    Dado que el enlace de red local se ha interrumpido
    Y el servidor vuelve a estar disponible
    Cuando el servicio detecta el retorno de la señal
    Y el sistema registra un tiempo de reconexión de <tiempo> segundos
    Entonces el sistema restablece la sesión automáticamente
    Y registra el tiempo de reconexión para seguimiento

    Ejemplos:
      | tiempo |
      | 5      |
      | 10     |
      | 30     |

  @US09
  Escenario: Almacenamiento local preventivo durante la desconexión
    Dado que la conexión con la base de datos central permanece interrumpida
    Y la línea continúa procesando residuos
    Cuando los sensores generan nuevos eventos de lectura
    Y el enlace principal no responde
    Entonces el sistema almacena las lecturas en el disco local hasta restablecer la red
