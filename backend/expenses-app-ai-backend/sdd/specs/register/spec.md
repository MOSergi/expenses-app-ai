# SPEC: Registro de usuarios

## 1. Objetivo

Implementar la funcionalidad de registro de usuarios en NestJS.

El usuario deberá proporcionar los siguientes datos:

- Nombre (`firstName`).
- Apellido (`lastName`).
- Email (`email`).
- Contraseña (`password`).

## 2. Validaciones (DTO)

Se deberá crear un DTO utilizando `class-validator` para validar los datos de entrada.

Validaciones requeridas:

- Todos los campos son obligatorios y no pueden ser nulos ni estar vacíos.
- El email debe tener un formato válido.
- La contraseña debe tener un mínimo de 10 caracteres.

Si alguna validación falla, se devolverá un `400 Bad Request`.

## 3. Controller

El controlador expondrá el endpoint:

`POST /users/register`

Su única responsabilidad será recibir la petición, validar los datos mediante el DTO y delegar la operación al servicio correspondiente.

## 4. Service

El servicio será el encargado de coordinar la lógica de negocio del registro.

El proceso deberá seguir estos pasos:

1. Comprobar si existe un usuario registrado con el email proporcionado, utilizando el repositorio.
2. Si el usuario ya existe, lanzar una excepción `409 Conflict`.
3. Si no existe, generar un hash de la contraseña utilizando bcrypt (se podrá utilizar `bcrypt` o `bcryptjs`).
4. Una vez generada la contraseña hasheada, llamar al repositorio para persistir el nuevo usuario.
5. Una vez insertado correctamente, utilizar el mapper correspondiente para transformar el usuario creado en el objeto de respuesta.

## 5. Repository / Entity

El repositorio será el encargado de realizar las operaciones de consulta e inserción en base de datos.

Se deberá disponer de una entidad `User` con los siguientes campos:

- `id`
- `firstName`
- `lastName`
- `email`
- `password`

El email deberá tener una restricción de unicidad en base de datos para evitar registros duplicados.

## 6. Mapper

Se deberá implementar un mapper específico para el registro de usuarios (`UserRegistrationMapper`).

Su responsabilidad será transformar el usuario creado en el objeto que devolveremos al cliente.

La respuesta deberá incluir exclusivamente:

- `id`
- `firstName`
- `lastName`
- `email`

En ningún caso se deberá devolver la contraseña, ni siquiera su hash.

## 7. Respuesta HTTP

Si el registro finaliza correctamente, se devolverá un `201 Created` con el siguiente objeto:

```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.doe@email.com"
}
```

### Errores esperados

| Situación | Código HTTP |
|---|---|
| Datos de entrada incorrectos | 400 |
| Email ya registrado | 409 |
| Error interno del servidor | 500 |

## 8. Consideraciones

- La contraseña nunca deberá almacenarse en texto plano.
- La contraseña hasheada nunca deberá exponerse en las respuestas.
- El controlador no deberá contener lógica de negocio.
- El servicio no deberá encargarse directamente de la persistencia.
- La restricción de unicidad del email deberá estar garantizada también a nivel de base de datos.