Feature: Auth - CreateToken Endpoint

  Background:
    * url baseUrl

  # Happy Path
  @createToken
  Scenario: Crear un token exitosamente con credenciales válidas
    Given path '/auth'
    And request { "username": "admin", "password": "password123" }
    And header Content-Type = 'application/json'
    When method POST
    Then status 200
    And match response == { token: '#string' }
    And match response.token != null

  # Unhappy Path
  Scenario: Fallo al crear un token con credenciales inválidas
    Given path '/auth'
    And request { "username": "admin", "password": "wrongpassword" }
    And header Content-Type = 'application/json'
    When method POST
    Then status 200
    And match response == { reason: 'Bad credentials' }