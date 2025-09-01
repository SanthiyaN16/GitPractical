Feature: POST API Request

  Background: 
    * url 'https://reqres.in/api'
    * header accept = 'application/json'
    * def expectedOutput = read('response.json')
    * def requestBody = read ("request.json")

  # Simple POST Request
  Scenario: Simple POST Request - Demo 1
    Given url 'https://reqres.in/api/users'
    And request {"name":"Santhiya", "Job":"IT"}
    When method POST
    Then status 201
    And print response

  # POST Request with Background
  Scenario: POST Request with Background - Demo 2
    Given path '/users'
    And request {"name":"Sathiesh", "Job":"Engineer"}
    When method POST
    Then status 201
    And print response

  # POST Request with Assertion
  Scenario: POST Request with Assertion - Demo 3
    Given path '/users'
    And request {"name":"Sathiesh", "Job":"Engineer"}
    When method POST
    Then status 201
    And match response == {"name": "Sathiesh", "Job": "Engineer", "id": "#string", "createdAt": "#string"}
    And print response

  # POST Request with Assertion from JSON file
  Scenario: POST Request with Assertion from JSON file - Demo 4
    Given path '/users'
    And request {"name":"Sathiesh", "Job":"Engineer"}
    When method POST
    Then status 201
    And match response == expectedOutput
    And match $ == expectedOutput
    And print response

  # POST with read Request body from JSON file - 1st Method
  Scenario: POST with read Request body from JSON file - 1st Method - Demo 5A
    Given path '/users'
    And def requestBody = read ("request.json")
    And request requestBody
    When method POST
    Then status 201
    And match response == expectedOutput
    And match $ == expectedOutput
    And print response

  # POST with read Request body from JSON file - 2nd Method
  Scenario: POST with read Request body from JSON file - 2nd Method - Demo 5B
    Given path '/users'
    And request requestBody
    When method POST
    Then status 201
    And match response == expectedOutput
    And match $ == expectedOutput
    And print response

  # POST with read Request body from JSON file - Relative Path
  Scenario: POST with read Request body from JSON file - Relative Path - Demo 6
    Given path '/users'
    And def projectPath = karate.properties['user.dir']
    And print projectPath
    And def filePath = projectPath + "/src/test/java/Data/request1.json"
    And print filePath
    And def requestBody = filePath
    And request requestBody
    When method POST
    Then status 201
    And print response

  # POST with read Request body from JSON file and Change Request Values
  Scenario: POST with read Request body from JSON file and Change Request Values - Demo 7
    Given path '/users'
    And def requestBody = read ("request.json")
    And requestBody.job = "Manager"
    And request requestBody
    When method POST
    Then status 201
    And match response == expectedOutput
    And match $ == expectedOutput
    And print response
