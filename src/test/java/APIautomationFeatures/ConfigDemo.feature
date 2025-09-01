Feature: karate-config Demo

  Background: 
    * url baseURL
    * header Accept = 'application/json'

  Scenario: Global Variable - Demo 1
    Given print name

  Scenario: BaseURL - Demo 2
    Given path '/users/2'
    When method GET
    Then status 200
    And print response
