Feature: GET API Request

  Background: 
    * url 'https://reqres.in/api'
    * header Accept = 'application/json'

  Scenario: Hello Santhiya Scenario
    * print 'Hello Santhiya'

  # GET request without Background
  Scenario: Get request without Background - Demo 1 - //https://reqres.in/
    Given url 'https://reqres.in/api/users?page=2'
    When method GET
    Then status 200
    And print response
    And print responseStatus
    And print responseTime
    And print responseHeaders
    And print responseCookies

  # GET request with Background & Path
  Scenario: Get request with Background & Path - Demo 2
    Given path '/users?page=2'
    When method GET
    Then status 200
    And print response

  # GET request with Background, Path & Params
  Scenario: Get request with Background, Path & Params - Demo 3
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response

  # GET request with Assertion
  Scenario: Get request with Assertion - Demo 4
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    And match response.data[0].first_name != null
    And assert response.data.length == 6
    And match response.data[4].id == 11
    And match $.data[4].last_name == 'Edwards'
    
    
    
    
    
    