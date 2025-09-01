Feature: PUT API Request

  Scenario: Simple PUT Request - Demo 1
    Given url 'https://reqres.in/api/users/2'
    And request {"name":"Santhiya", "Job":"IT"}
    When method PUT
    Then status 200
    And print response

  Scenario: Simple PATCH Request - Demo 1
    Given url 'https://reqres.in/api/users/2'
    And request {"name":"Santhiya"}
    When method PATCH
    Then status 200
    And print response
