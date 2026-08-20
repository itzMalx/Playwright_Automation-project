@Mylambigai
Feature: Mylambigai_7/7/2026 In Course Management Add Course Structure

    Background:
        Given Admin on the Dashboard Page after Login
        And Admin navigate to Course Management Page

@myl @valid @add
    Scenario Outline: Add a new module to the course structure
        And Admin click add Course Structure for the "<course>"
        When Admin clicks the Add Module icon
        And Admin enters the required "<module>" details
        And Admin clicks the Add Module button
        Then the newly added module should be displayed in the Module table

        Examples:
            | course     | module  |
            | KIO-BTI-SKI-001 | Testing |

@myl @valid @export
    Scenario: Export the course structure as an Excel file
        And Admin clicks the Add Course Structure button for the course
        And verifies that a course structure is present in the table
        When Admin clicks the Print button
        And selects the Excel export option
        Then the Excel file should be downloaded

@myl @invalid
    Scenario Outline: Add module with invalid module name
        And Admin clicks Add Course Structure for the "<course>"
        When Admin clicks the Add Module icon
        And Admin enters the required "<module>" details
        And click the Add Module button
        Then an "<error>" message should be displayed

        Examples:
            | course     | module  | error                        |
            | K-BTI-PT-001 |         | Title is required for module |
            #| K-BTI-PT-001 | @@@@@@@ | Invalid                      |
            #| K-BTI-PT-001 | 1       | Invalid                      |



