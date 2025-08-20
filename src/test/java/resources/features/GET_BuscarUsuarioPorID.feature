Feature: Buscar usuario por ID

  Background:
    * url urlBase
    * def buscarId = karate.read('classpath:resources/request/buscarPorID.json')
    * def buscarId_e = karate.read('classpath:resources/request/unHappypath_buscarUsuario.json')

  @BuscarUsuarioPorId @Happypath
  Scenario: Obtener un usuario específico por su ID
    Given path 'usuarios', buscarId._id
    When method get
    Then status 200
    And match response contains {nome: '#string', email: '#string', administrador: '#string', _id: '#string' }
    * print 'Usuario encontrado:', response

  @BuscarUsuarioError @unHappypath
  Scenario: Buscar un usuario inexistente - mensaje de error
    Given path 'usuarios', buscarId_e._id
    When method get
    Then status 400
    And match response.message == "Usuário não encontrado"
    * print 'Mensaje de error:', response.message