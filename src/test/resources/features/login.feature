Feature: Login

  @loginPositive
  Scenario: Successful login
    Given User launches Chrome browser
    When User opens ilcarro HomePage
    And User clicks on Login Link
    And User enters correct data
    And User clicks on Yalla  button
    Then User verifies Success message is displayed
    And User close browser

    @wrongPassword
    Scenario Outline: Login with correct email and wrong password
      Given User launches Chrome browser
      When User opens ilcarro HomePage
      And User clicks on Login Link
      And User enters correct email and wrong password
      |email  |password    |
      |<email>|<password>  |
      And User clicks on Yalla  button
      Then User verifies Error message is displayed
      And User close browser
      Examples:
        | email | password |
        |   ilcarro@mail.com    |  Ilcarro1234    |
        |   ilcarro@mail.com    |  ilcarro1234    |
        |   ilcarro@mail.com    |  ILCARRO1234    |
        |   ilcarro@mail.com    |  Шдсфккщ1234    |

