Feature: Casos negativos de Usuarios

Scenario: No permitir registrar un email duplicado

    * def DataGenerator = Java.type('helpers.DataGenerator')
    * def email = DataGenerator.randomEmail()

    Given url baseUrl + '/usuarios'
    And request
    """
    {
      "nome": "Usuario Uno",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201

    Given url baseUrl + '/usuarios'
    And request
    """
    {
      "nome": "Usuario Dos",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 400
    And match response.message == "Este email já está sendo usado"

Scenario: Buscar un usuario inexistente

    Given url baseUrl + '/usuarios/123456789'
    When method GET
    Then status 400

Scenario: Eliminar un usuario inexistente

    Given url baseUrl + '/usuarios/123456789'
    When method DELETE
    Then status 200