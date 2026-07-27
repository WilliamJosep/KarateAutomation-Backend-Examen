Feature: Registrar Usuario

Scenario: Registrar un nuevo usuario

    * def DataGenerator = Java.type('helpers.DataGenerator')

    * def nombre = DataGenerator.randomName()
    * def email = DataGenerator.randomEmail()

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

    And match response.message == "Cadastro realizado com sucesso"
    And match response._id == '#string'

    * print 'Usuario creado:', response._id