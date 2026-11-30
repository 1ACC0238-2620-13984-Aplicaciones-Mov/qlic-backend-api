# language: es
@monitoring @us14
Característica: Consulta del dashboard de monitoreo y soporte sin conexión

  Antecedentes:
    Dado que el suscriptor dispone de historial de lecturas sincronizadas previamente

  Escenario: Cargar datos consolidados del dashboard cuando existe conectividad (US14 - Escenario 1)
    Cuando la aplicación solicita el resumen en "/api/v1/monitoring/dashboard"
    Entonces el servidor responde con código 200 OK
    Y entrega el consumo acumulado, caudal actual, presión y estado de dispositivos

  Escenario: Visualizar última instantánea sincronizada ante pérdida de red (US14 - Escenario 2)
    Dado que el dispositivo móvil pierde conexión a internet tras una sincronización previa
    Cuando el suscriptor abre el dashboard de monitoreo en la aplicación
    Entonces se muestran los últimos datos almacenados en caché local sin bloquear la interfaz
    Y se muestra un indicador visual de modo sin conexión hasta recuperar la red