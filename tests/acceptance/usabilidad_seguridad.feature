# language: es
Característica: Usabilidad y seguridad del sistema
  Como usuario de ReciclaALL
  Quiero interactuar con una interfaz clara y un acceso restringido
  Para operar con agilidad y resguardar la información.

  @US11
  Esquema del escenario: Navegación a funciones principales en un máximo de dos toques
    Dado que el operador interactúa con la pantalla táctil de la estación
    Y la interfaz muestra la pantalla inicial
    Cuando el operador accede a la función deseada mediante <toques> toques
    Entonces el sistema <resultado_navegacion>

    Ejemplos:
      | toques | resultado_navegacion                                                     |
      | 1      | permite el acceso y considera la navegación dentro del límite             |
      | 2      | permite el acceso y considera la navegación dentro del límite             |
      | 3      | identifica que la navegación supera el máximo permitido de dos toques     |

  @US11
  Escenario: Confirmación táctil con botones optimizados para guantes
    Dado que el operador lleva puestos guantes de protección industrial
    Y requiere confirmar una orden en la interfaz
    Cuando el usuario toca la superficie de un botón principal
    Y el panel registra el contacto
    Entonces la interfaz resalta el botón con un borde brillante

  @US12
  Escenario: Autenticación exitosa de usuario autorizado
    Dado que un usuario con rol de supervisor de SSOMA o jefe de planta ingresa a la pantalla de inicio de sesión
    Y el sistema exige credenciales de acceso
    Cuando el usuario ingresa sus credenciales válidas
    Y el módulo confirma el rol asignado
    Entonces el sistema concede el acceso desplegando el Dashboard SSOMA

  @US12
  Escenario: Bloqueo de acceso a cuentas no autorizadas
    Dado que un usuario intenta acceder a la dirección web del Dashboard SSOMA
    Y su cuenta no posee privilegios de supervisión
    Cuando ingresa sus credenciales en el formulario
    Y el sistema verifica la tabla de permisos
    Entonces el sistema deniega la entrada mostrando una alerta de permisos insuficientes
