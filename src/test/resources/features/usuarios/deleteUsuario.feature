Feature: Eliminar usuario

Scenario: Crear y eliminar un usuario

    * def DataGenerator = Java.type('helpers.DataGenerator')

    * def nombre = DataGenerator.randomName()
    * def email = DataGenerator.randomEmail()

    # Crear usuario
    Given url baseUrl + '/usuarios'
    And request
    """
    {
      "nome": "#(nombre)",
      "email": "#(email)",
      "password": "Test123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201

    * def usuarioId = response._id

    # Eliminar usuario
    Given url baseUrl + '/usuarios/' + usuarioId
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"

    # Verificar que ya no existe
    Given url baseUrl + '/usuarios/' + usuarioId
    When method GET
    Then status 400
    And match response.message == "Usuário não encontrado"