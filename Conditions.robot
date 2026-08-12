*** Settings ***

*** Variables ***


*** Test Cases ***
Test03
    ${a}    Set Variable    10
    # Set Test Variable    ${b}    20
    # Set Suite Variable    ${c}    30
    # IF    ${a}>${b}
        Log    a is greater
    # ELSE IF    ${b}<=${a}
        Log    b is greater
    # ELSE
        Log    c is greater
    # END
   