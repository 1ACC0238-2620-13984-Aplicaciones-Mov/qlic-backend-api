# language: es
@monitoring @simulacion
Característica: Modo demostración del medidor y simulación de flujo en vivo

  Antecedentes:
    Dado que el servicio de simulación programada está habilitado en el servidor
    Y existe un dispositivo IoT vinculado a un Water Point activo

  Escenario: Ingesta de lectura periódica generada por el simulador de medidor
    Cuando el modo demostración registra una lectura normal en "/api/v1/consumption-readings"
    Entonces el sistema persiste la telemetría con fecha y caudal del dispositivo
    Y actualiza las métricas consolidadas en "/api/v1/monitoring/dashboard"

  Escenario: Simulación de escenario de fuga para demostración en vivo con notificación push
    Cuando el modo demostración inyecta un caudal anómalo sostenido
    Entonces se dispara una alerta de fuga en el Bounded Context de Alerting
    Y se despacha una notificación push de prueba mediante "/api/v1/notifications/test"