*** Settings ***
Library    SeleniumLibrary
Resource   ../Resource/keyword.robot
Suite Setup    Open Browser To OrangeHRM
Suite Teardown    Close Browser
Test Setup       Login To OrangeHRM
Test Teardown    Logout
Library    DataDriver   ../Data/Employee.csv   
Test Template    End To End OrangeHRM Flow 

*** Test Cases ***
Employee Test    FirstName    LastName
*** Keywords ***
End To End OrangeHRM Flow
    [Arguments]    ${FirstName}    ${LastName}
    Add Employee    ${FirstName}    ${LastName}
    Search Employee    ${FirstName}    ${LastName}


