*** Settings ***
Library    Collections
*** Variables ***
${scalar}    value
@{list}    apple    banana    orange
&{dict}    name=shyam    pwd=test
*** Test Cases ***
Test02
    Log    ${scalar}
    Log    ${list}
    Log    ${dict}
    Log    ${list}[0]
    Log    ${dict}[name]
    Append To List    ${list}    mango
    ${dict_1}    Get Dictionary Keys    ${dict}
    Log    ${dict_1}
    ${status}    Run Keyword And Return Status    Should Contain    ${list}      grapes
    Log    ${status}