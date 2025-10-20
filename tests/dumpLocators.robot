*** Settings ***
Resource    ../resources/pages/CalculatorPage.robot
Suite Setup     Open Calculator
Suite Teardown  Close Calculator

*** Test Cases ***
Inspect Locators
    Dump Calculator Tree
