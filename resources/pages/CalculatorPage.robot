*** Settings ***
Resource    ../utils/Utils.robot
Library     RPA.Windows
Library     Process

*** Variables ***
${APP_PATH}         C:\\Windows\\System32\\calc.exe
${WINDOW}           name:Calculator

# Use AutomationIds (preferred). Adjust if your build differs.
${RESULT_FIELD}     id:CalculatorResults
${BTN_CLEAR}        id:clearEntryButton
${BTN_EQUALS}       id:equalButton
${BTN_PLUS}         id:plusButton
${BTN_0}            id:num0Button
${BTN_1}            id:num1Button  # Däru nennt die "automationid" und nicht "id" und bei ihm gehts.
${BTN_2}            id:num2Button
${BTN_3}            id:num3Button
${BTN_4}            id:num4Button
${BTN_5}            id:num5Button
${BTN_6}            id:num6Button
${BTN_7}            id:seven
${BTN_8}            id:num8Button
${BTN_9}            id:num9Button

*** Keywords ***
Open Calculator
    ${p}=    Start Process    ${APP_PATH}    shell=True    stdout=NONE    stderr=NONE
    Set Suite Variable    ${CALC_PROC}    ${p}
    # Attach/focus window (works across rpaframework versions)
    Wait Until Keyword Succeeds    40x    200 ms    Control Window    ${WINDOW}
    Sleep    0.3

Close Calculator
    Run Keyword And Ignore Error    Control Window    ${WINDOW}
    Run Keyword And Ignore Error    Close Window
    Sleep    0.3
    Run Keyword And Ignore Error    Terminate Process    ${CALC_PROC}    kill=True
    Run Keyword And Ignore Error    Run Process    taskkill    /IM    CalculatorApp.exe    /F
    Run Keyword And Ignore Error    Run Process    taskkill    /IM    calc.exe             /F

Clear Calculator
    Click Button    ${BTN_CLEAR}

Click Digit
    [Arguments]    ${digit}
    ${map}=    Create Dictionary
    ...    0=${BTN_0}    1=${BTN_1}    2=${BTN_2}    3=${BTN_3}    4=${BTN_4}
    ...    5=${BTN_5}    6=${BTN_6}    7=${BTN_7}    8=${BTN_8}    9=${BTN_9}
    ${loc}=    Get From Dictionary    ${map}    ${digit}
    Click Button    ${loc}

Enter Number
    [Arguments]    ${number}
    FOR    ${ch}    IN    @{list}    ${number}
        Click Digit    ${ch}
    END

Press Plus
    Click Button    ${BTN_PLUS}

Press Equals
    Click Button    ${BTN_EQUALS}

Read Result
    # Read via UIA; some builds expose 'Name' only
    ${status}    ${raw}=    Run Keyword And Ignore Error    Get Value       ${RESULT_FIELD}
    IF    "${status}" == "FAIL"
        ${raw}=    Get Attribute    ${RESULT_FIELD}    Name
    END
    ${value}=  Get Digits From Text    ${raw}
    RETURN    ${value}

# Optional: dump the UI tree to results/log.html to verify AutomationIds
Dump Calculator Tree
    Control Window    ${WINDOW}
    Print Tree
