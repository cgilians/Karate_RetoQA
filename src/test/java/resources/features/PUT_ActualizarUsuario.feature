Feature: Actualizar datos de usuario existente

  Background:
    * url urlBase
    * def userId = '1mwuMqDwqxnlVhOx'
    * def datosActualizados = karate.read('classpath:resources/request/actualizarUsuario.json')
    * def datosActualizados_e = karate.read('classpath:resources/request/unHappypath_actualizarUsuario.json')

  @ActualizarUsuario @Happypath
  Scenario: Actualizar los datos de usuario por ID
    Given path 'usuarios', userId
    And request datosActualizados
    When method put
    Then status 200
    And match response.message == 'Registro alterado com sucesso'
    * print 'Usuario actualizado:', response

  @ActualizarUsuarioError @unHappypath
  Scenario: Actualizar los datos de usuario - mensaje de error
    Given path 'usuarios', userId
    And request datosActualizados_e
    When method put
    Then status 400
    And match response.message == "Este email já está sendo usado"
    * print 'Mensaje de error:', response