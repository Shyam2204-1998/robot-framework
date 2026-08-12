*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${browser}    chrome
${url}    https://www.bigbasket.com 
*** Test Cases ***
Testaddtocart
    Open Browser    ${url}       ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    10
    ${status}    Run Keyword And Return Status    Element Should Be Visible    (//*[text()='Exotic Fruits & Veggies'])[2]
    Run Keyword If     ${status} == ${True}    Click Element    (//*[text()='Exotic Fruits & Veggies'])[2]
    Click Image    //*[@title='fresho! Capsicum - Green 1 kg']
    Switch Window    New
    Capture Page Screenshot    evidence
    Click Button    (//*[text()='Add to basket'])[1]
    Close Browser

    

    