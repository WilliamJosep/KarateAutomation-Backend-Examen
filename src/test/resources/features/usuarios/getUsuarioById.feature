Feature: Obtener usuario por ID

Scenario: Crear usuario y consultarlo por ID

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

    # Consultar usuario
    Given url baseUrl + '/usuarios/' + usuarioId
    When method GET
    Then status 200

    And match response == read('classpath:schemas/usuarioSchema.json')
    And match response.nome == nombre
    And match response.email == email
    And match response._id == usuarioId