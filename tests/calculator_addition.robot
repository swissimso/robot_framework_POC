*** Settings ***
Resource    ../resources/pages/CalculatorPage.robot
Suite Setup     Open Calculator
Suite Teardown  Close Calculator

*** Test Cases ***
Add Two Numbers — Check Result
    [Tags]    smoke
    Given Calculator is ready
    When I add numbers    12    7
    Then Result should be    19

*** Keywords ***
Calculator is ready
    Clear Calculator

I add numbers
    [Arguments]    ${a}    ${b}
    Enter Number   ${a}
    Press Plus
    Enter Number   ${b}
    Press Equals

Result should be
    [Arguments]    ${expected}
    ${got}=    Read Result
    Should Be Equal As Integers    ${got}    ${expected}
