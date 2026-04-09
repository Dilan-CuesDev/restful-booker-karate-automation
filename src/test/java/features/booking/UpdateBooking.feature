Feature: Booking - UpdateBooking Endpoint

  Background:
    * url baseUrl
    # Llamamos al feature de Auth para obtener un token válido dinámicamente
    * def authFeature = call read('classpath:features/auth/CreateToken.feature@createToken')
    * def authToken = authFeature.response.token

    # Obtenemos un ID de reserva válido
    Given path '/booking'
    When method GET
    Then status 200
    * def bookingId = response[0].bookingid

    * def updatePayload =
      """
      {
        "firstname" : "James",
        "lastname" : "Brown",
        "totalprice" : 111,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2018-01-01",
          "checkout" : "2019-01-01"
        },
        "additionalneeds" : "Breakfast"
      }
      """

  # Happy Path
  Scenario: Actualizar una reserva exitosamente con un token válido
    Given path '/booking', bookingId
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And cookie token = authToken
    And request updatePayload
    When method PUT
    Then status 200
    And match response.firstname == 'James'
    And match response.lastname == 'Brown'

  # Unhappy Path
  Scenario: Fallo al actualizar una reserva sin proveer el token
    Given path '/booking', bookingId
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And request updatePayload
    When method PUT
    Then status 403
    And match response == 'Forbidden'