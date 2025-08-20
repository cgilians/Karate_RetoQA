Feature: Lista todos los usuarios

  Background:
    * url urlBase

  @ListarUsuarios @Happypath
  Scenario: Obtener lista de usuarios - respuesta exitosa 200
    Given path 'usuarios'
    When method get
    Then status 200
    And match response.usuarios != null
    And match response.quantidade == '#number'
    #Imprimir toda la lista de usuarios
    * print 'usuarios:', response.usuarios
    # Imprimir la cantidad de usuarios
    * print 'Cantidad de usuarios:', response.quantidade