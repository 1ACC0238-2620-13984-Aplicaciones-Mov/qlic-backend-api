# language: es
@iam @us08
Característica: Invitación de miembros y acceso compartido a la cuenta

  Antecedentes:
    Dado que el suscriptor titular tiene una cuenta activa en Qlic

  Escenario: Enviar invitación de acceso compartido a otro usuario (US08 - Escenario 1)
    Cuando el titular envía una invitación en "/api/v1/invitations" indicando correo y rol
    Entonces el sistema responde con código 201 Created
    Y registra la invitación en estado pendiente para el destinatario

  Escenario: Aceptar invitación y acceder a cuenta compartida tras iniciar sesión (US08 - Escenario 2)
    Dado que el usuario invitado inicia sesión en "/api/v1/authentication/sign-in"
    Cuando acepta la invitación pendiente en "/api/v1/invitations/{invitationId}/acceptance"
    Entonces el sistema responde con código 200 OK
    Y la cuenta del titular aparece listada en "/api/v1/accounts/shared-with-me"

  Escenario: Revocar acceso compartido de un usuario autorizado
    Cuando el titular revoca el permiso en "/api/v1/authorized-users/{authorizedUserId}"
    Entonces el miembro pierde el acceso de monitoreo sobre la cuenta compartida