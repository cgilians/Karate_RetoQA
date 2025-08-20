# Karate Reto QA
Este es un proyecto que contiene pruebas automatizadas para la API de Serverest.dev utilizando Karate DSL.

## Requisitos previos
Java 8 o superior
Maven
Karate DSL
IDE (IntelliJ, VSCode, etc.)
Git
Navegador web
Postman (opcional)

## Features Implementados
- GET_ListarUsuarios.feature: Lista todos los usuarios.
- POST_RegistrarUsuario.feature: Registra un nuevo usuario.
- GET_BuscarUsuarioPorID.feature: Busca un usuario por ID.
- PUT_ActualizarUsuario.feature: Actualiza un usuario existente.
- DELETE_EliminarUsuario.feature: Elimina un usuario por ID.

# Ejecutar por etiqueta
test -Dkarate.options="--tags @RegistrarUsuario"