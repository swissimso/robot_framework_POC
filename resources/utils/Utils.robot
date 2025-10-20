*** Settings ***
Library    RPA.Windows
Library    String

*** Keywords ***
Click Button
    [Arguments]    ${locator}
    Wait Until Keyword Succeeds    20x    300 ms    Click    ${locator}

Get Digits From Text
    [Arguments]    ${text}
    # Keep optional leading minus; strip everything else that isn't a digit
    ${clean}=    Replace String Using Regexp    ${text}    [^0-9-]    ${EMPTY}
    RETURN    ${clean}