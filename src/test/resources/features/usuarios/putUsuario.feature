Feature: Actualizar usuario

Scenario: Crear y actualizar un usuario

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

    # Datos actualizados
    * def nuevoNombre = "Usuario Actualizado"
    * def nuevoEmail = DataGenerator.randomEmail()

    # Actualizar usuario
    Given url baseUrl + '/usuarios/' + usuarioId
    And request
    """
    {
      "nome": "#(nuevoNombre)",
      "email": "#(nuevoEmail)",
      "password": "Test123456",
      "administrador": "false"
    }
    """
    When method PUT
    Then status 200

    And match response.message == "Registro alterado com sucesso"

    # Verificar actualización
    Given url baseUrl + '/usuarios/' + usuarioId
    When method GET
    Then status 200

    And match response.nome == nuevoNombre
    And match response.email == nuevoEmail
    And match response.administrador == "false"