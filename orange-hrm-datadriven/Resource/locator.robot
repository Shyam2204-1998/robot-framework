*** Variables ***
# Login Page
${LOGIN_USERNAME}    xpath=//input[@name='username']
${LOGIN_PASSWORD}    xpath=//input[@name='password']
${LOGIN_BUTTON}      css=button[type='submit']

# Dashboard
${WELCOME_LINK}      xpath=//span[@class='oxd-userdropdown-tab']
${LOGOUT_LINK}       xpath=//a[text()='Logout']

# PIM Module
${PIM_MODULE}        xpath=//span[text()='PIM']
${ADD_EMPLOYEE}      //a[text()='Add Employee']
${EMP_LIST}          //a[text()='Employee List']

# Add Employee Page
${FIRSTNAMEBOX}         css=input[name='firstName']
${LASTNAMEBOX}          css=input[name='lastName']
${SAVE_BUTTON}       xpath=//button[@type='submit']

# Employee Search
${SEARCH_NAME}       xpath=//input[@placeholder='Type for hints...']
${SEARCH_BUTTON}     css=button[type='submit']

