Feature: Eliminar usuario existente

  Background:
    * url urlBase
    * def eliminarId = karate.read('classpath:resources/request/eliminarUsuario.json')
    * def eliminarId_e = karate.read('classpath:resources/request/unHappypath_eliminarUsuario.json')

  @EliminarUsuario @Happypath
  Scenario: Eliminar usuario por ID
    Given path 'usuarios', eliminarId._id
    When method delete
    Then status 200
    And match response.message == 'Registro excluído com sucesso'
    * print 'Usuario eliminado:', response

  @EliminarUsuarioError @unHappypath
  Scenario: Eliminar usuario - mensaje de error
    Given path 'usuarios', eliminarId_e._id
    When method delete
    Then status 400
    And match response.message == 'Não é permitido excluir usuário com carrinho cadastrado'
    * print 'Mensaje de error:', response