# language: es
Característica: Segregación temprana de residuos en línea
  Como personal de segregación
  Quiero que la máquina procese automáticamente los residuos en la faja transportadora
  Para evitar accidentes laborales durante el horario operativo.

  @US01
  Escenario: Clasificación de lotes de residuos por colores de riesgo
    Dado que un lote de residuos ingresa a la cámara de escaneo
    Cuando los sensores analizan la composición del lote
    Y el sistema determina el nivel de riesgo
    Entonces la máquina categoriza el lote por el color de riesgo correspondiente

  @US01
  Escenario: Asignación de color amarillo por defecto a residuos no reconocidos
    Dado que un residuo ingresa a la cámara de escaneo con baja visibilidad
    Y su firma física no coincide con la base de datos
    Cuando el algoritmo no logra determinar la categoría del lote
    Y transcurre el tiempo límite de análisis
    Entonces el sistema asigna la categoría de color amarillo de precaución por defecto

  @US02
  Escenario: Generación de alerta inmediata ante material peligroso
    Dado que la maquinaria está operando en la línea de producción
    Y el personal de segregación supervisa el proceso
    Cuando el sistema detecta la presencia de material peligroso
    Y se activa la verificación automática de seguridad
    Entonces el sistema emite una alarma de peligro inmediata

  @US02
  Escenario: Restablecimiento del estado tras retirar el material peligroso
    Dado que el sistema mantiene activa la alarma por material peligroso
    Y el personal de segregación remueve el residuo peligroso de la faja
    Cuando los sensores escanean la zona de inspección
    Y el sistema confirma la ausencia del material de riesgo
    Entonces el sistema apaga la alarma sonora de la línea

  @US03
  Escenario: Envío de señal al actuador externo para desviar un residuo
    Dado que el residuo avanza por la faja transportadora
    Y el módulo de segregación física permanece activo
    Cuando el sistema identifica la categoría del material procesado
    Y el objeto llega al punto del desviador automático
    Entonces el software de la máquina envía una señal al actuador externo para realizar el desvío automático

  @US03
  Escenario: Detención preventiva por bloqueo en la rampa de desvío
    Dado que el actuador físico realiza el desvío de un residuo
    Y la rampa de salida experimenta un bloqueo de material
    Cuando el sensor de paso detecta la presencia continua del objeto por más de 3 segundos
    Y la rampa no se despeja
    Entonces el sistema detiene automáticamente la faja transportadora

  @US04
  Escenario: Activación del indicador visual por cambio de categoría
    Dado que el área de segregación mantiene operaciones normales
    Y el panel visual se encuentra conectado al controlador central
    Cuando el sistema registra la categoría del residuo escaneado
    Y se actualiza el estado de la línea
    Entonces el panel visual enciende los indicadores lumínicos correspondientes al riesgo detectado

  @US04
  Escenario: Notificación visual ante pérdida de comunicación con el panel
    Dado que la unidad central envía datos de estado hacia el panel visual
    Y la conexión física de comunicación se interrumpe
    Cuando el panel detecta la falta de señal de datos
    Y transcurre el tiempo máximo de espera
    Entonces el panel visual parpadea en color ámbar de falla

  @US05
  Escenario: Emisión de señal sonora de advertencia
    Dado que el operador trabaja en la zona de la faja transportadora
    Y los altavoces de la línea están activos
    Cuando el módulo de detección identifica un residuo fuera de norma
    Y se confirma la condición de riesgo
    Entonces la máquina emite un tono auditivo de intensidad adecuada para la planta

  @US05
  Escenario: Silenciamiento temporal de la alarma sonora
    Dado que la alarma sonora se encuentra activa por una anomalía
    Y el operador toma conocimiento del evento en la estación
    Cuando el operador presiona el botón físico de silenciar en el tablero
    Y la condición de falla continúa en atención
    Entonces el sistema silencia el tono auditivo por un periodo máximo de tres minutos
