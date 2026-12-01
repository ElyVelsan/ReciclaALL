# language: es
Característica: Monitoreo analítico SSOMA
  Como supervisor de SSOMA o jefe de planta
  Quiero disponer de herramientas analíticas interactivas sobre residuos
  Para evaluar los índices de riesgo en materia de seguridad.

  @US06
  Escenario: Despliegue de métricas del turno en la pantalla principal
    Dado que el supervisor de SSOMA o jefe de planta inicia sesión en el portal web
    Y existen registros operativos del turno en curso
    Cuando el usuario accede a la pantalla principal del Dashboard SSOMA
    Y la plataforma consulta los datos del servidor
    Entonces el sistema despliega los contadores de residuos del turno activo

  @US06
  Escenario: Actualización de contadores ante un nuevo evento de riesgo
    Dado que el supervisor mantiene abierta la vista principal del Dashboard
    Y la faja transportadora detecta un nuevo residuo peligroso
    Cuando el evento se registra en la base de datos central
    Y se ejecuta la sincronización en segundo plano
    Entonces el sistema incrementa el contador de alertas en pantalla sin recargar la página

  @US07
  Escenario: Generación de reporte estadístico de peligrosidad
    Dado que el supervisor de SSOMA o jefe de planta se encuentra en el módulo de reportes SSOMA
    Y la línea ha procesado lotes durante la jornada
    Cuando el usuario solicita el reporte consolidado de peligrosidad
    Y se procesa la información de los sensores
    Entonces el sistema muestra tablas con el índice de residuos peligrosos

  @US07
  Escenario: Exportación de datos estadísticos a archivo descargable
    Dado que el supervisor consulta las estadísticas de residuos peligrosos
    Y el módulo dispone del botón de exportación
    Cuando el usuario hace clic en el botón de descarga de datos
    Y confirma el periodo seleccionado
    Entonces el sistema genera un archivo descargable con la información del reporte
