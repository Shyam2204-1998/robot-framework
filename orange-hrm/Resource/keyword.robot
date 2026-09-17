*** Settings ***
Library    SeleniumLibrary
Resource   environment.robot
Resource   locator.robot


*** Keywords ***
Open Browser To OrangeHRM
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login To OrangeHRM
    Set Browser Implicit Wait   5s
    Input Text    ${LOGIN_USERNAME}    ${USERNAME}
    Input Text    ${LOGIN_PASSWORD}    ${PASSWORD}
    Click Element   ${LOGIN_BUTTON}
    Wait Until Page Contains Element    ${WELCOME_LINK}

End To End OrangeHRM Flow
    [Arguments]    ${FirstName}    ${LastName}
    Add Employee    ${FirstName}    ${LastName}
    Search Employee    ${FirstName}    ${LastName}

Add Employee
    [Arguments]    ${FirstName}    ${LastName}
    Click Element    ${PIM_MODULE}
    Click Element    ${ADD_EMPLOYEE}
    Input Text    ${FIRSTNAMEBOX}   ${FirstName}
    Input Text    ${LASTNAMEBOX}     ${LastName}
    Click Element   ${SAVE_BUTTON}
    #Wait Until Page Contains Element    ${FirstName}
    Capture Page Screenshot    C:\\Users\\shyam\\Downloads\\Learning\\Python+robotframework\\orange-hrm\\Reports\\add_${FirstName}_${LastName}.jpg
    Click Element    ${PIM_MODULE}
    #Click Element    ${EMP_LIST}
    

Search Employee
    [Arguments]    ${FirstName}    ${LastName}
    Input Text       ${SEARCH_NAME}    ${FirstName} ${LastName}
    Click Element    ${SEARCH_BUTTON}
    Wait Until Page Contains    ${FirstName}
    Capture Page Screenshot    ../orange-hrm/Reports/add_${FirstName}_${LastName}.png

Logout
    Click Element    ${WELCOME_LINK}
    Click Element    ${LOGOUT_LINK}
    Wait Until Page Contains Element    ${LOGIN_BUTTON}

