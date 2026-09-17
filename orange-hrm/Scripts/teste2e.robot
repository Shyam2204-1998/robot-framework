*** Settings ***
Library    SeleniumLibrary
Resource    ../Resource/keyword.robot
Suite Setup    Open Browser To OrangeHRM
Suite Teardown    Close Browser
Test Setup       Login To OrangeHRM
Test Teardown    Logout

*** Test Cases ***
Add Employee John Doe
    End To End OrangeHRM Flow    John    Doe

Add Employee Alice Smith
    End To End OrangeHRM Flow    Alice   Smith

Add Employee Robert Brown
    End To End OrangeHRM Flow    Robert  Brown
