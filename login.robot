*** Settings ***
Library    SeleniumLibrary
*** Variables ***
*** Test Cases ***
Testlogin
    Open Browser    https://demowebshop.tricentis.com/    chrome
    Maximize Browser Window
    Click Element    class=ico-login
    Sleep     5
    Input Text    id=Email    abcqa@xyz.com
    Input Password    id=Password   Test@123
    Click Button    css=.button-1.login-button
    Close Browser
    