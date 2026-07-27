Feature: Gestión de Usuarios

  Scenario: Obtener listado de usuarios

    Given url baseUrl + '/usuarios'
    When method GET
    Then status 200

    And match response contains { usuarios: '#[]' }