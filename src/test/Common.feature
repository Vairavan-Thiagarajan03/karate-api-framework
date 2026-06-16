Feature: Common feature file

  Background:
    * def BaseUrl = 'https://petstore.swagger.io/v2'

  @Create
  Scenario:
    Given url BaseUrl
    And path '/pet'
    And request req
    When method POST
    Then status 200

  @Retrieve
  Scenario:
    Given url BaseUrl
    And path '/pet/', id
    When method GET
    Then status 200
