Feature: A dashboard for each role of University Space
  As one of the people of the space
  I want to land on the dashboard of my role, with the Professor Sage beside it
  So that what I need is the first thing I see

  Scenario Outline: The front page is the dashboard of the role
    Given I am a logged in user with the "<role>" user
     When I go to "/"
     Then I should see "<dashboard>"
      And I should see "<item>"
      And I should see "Edit profile"
      And the chat panel should be titled "Professor Sage"

    Examples:
      | role             | dashboard        | item                 |
      | University staff | University staff | Research             |
      | Faculty          | Faculty          | My research projects |
      | Student          | Student          | Courses              |
