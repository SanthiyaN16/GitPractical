Feature: DELETE API Request

  Scenario: Simple DELETE Request - Demo 1
    Given url 'https://reqres.in/api/users/2'
    When method DELETE
    Then status 204
    And print response
