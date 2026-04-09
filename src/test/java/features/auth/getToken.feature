Feature: Obtener Token

  Scenario: Generar token
    Given url baseUrl
    And path 'auth'
    And request
      """
      {
        "username": "admin",
        "password": "password123"
      }
      """
    When method POST
    Then status 200
    * def token = response.token