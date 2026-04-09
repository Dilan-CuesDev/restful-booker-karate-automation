Feature: Booking - GetBooking Endpoint

  Background:
    * url baseUrl

  # Happy Path
  Scenario: Obtener una reserva existente por ID
    # Primero buscamos todas las reservas y tomamos el primer ID para asegurar que exista
    Given path '/booking'
    When method GET
    Then status 200
    * def firstBookingId = response[0].bookingid

    # Ahora obtenemos el detalle de esa reserva
    Given path '/booking', firstBookingId
    And header Accept = 'application/json'
    When method GET
    Then status 200
    # Validación de esquema JSON
    And match response ==
      """
      {
        firstname: '#string',
        lastname: '#string',
        totalprice: '#number',
        depositpaid: '#boolean',
        bookingdates: {
          checkin: '#string',
          checkout: '#string'
        },
        additionalneeds: '##string'
      }
      """

  # Unhappy Path
  Scenario: Obtener error al consultar un ID de reserva inexistente
    Given path '/booking/999999999'
    And header Accept = 'application/json'
    When method GET
    Then status 404
    And match response == 'Not Found'