Feature: Registrar usuario nuevo

  Background:
    * url urlBase
    * def nuevoUsuario = karate.read('classpath:resources/request/crearUsuario.json')
    * def nuevoUsuario_e = karate.read('classpath:resources/request/unHappypath_crearUsuario.json')

  @RegistrarUsuario @Happypath
  Scenario: Registrar usuario nuevo exitosamente
    Given path 'usuarios'
    And request nuevoUsuario
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'
    * print 'Mensaje de respuesta:', response.message, '- Usuario registrado con ID:', response._id

  @RegistrarUsuarioError @unHappypath
  Scenario: Registrar usuario nuevo - mensaje de error por correo
    Given path 'usuarios'
    And request nuevoUsuario_e
    When method post
    Then status 400
    And match response.email == 'email é obrigatório'
    * print response