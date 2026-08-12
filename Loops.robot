*** Settings ***
Library    Collections
*** Variables ***
${a}    6

*** Test Cases ***
Testloop1
    FOR    ${i}   IN RANGE    4    10
        IF     ${i}==${a}
        Log    Value matches
        END
    END

Testloop2
    @{list}    Set Variable    a    b    c
    @{list1}   Create List    d    e    f
    FOR    ${li}    IN    ${list}
        Log    ${li}    #print values as list in single line
    END
    FOR    ${l}    IN    @{list1}
        Log     ${l}    #print value in next lines
        
    END
    
 
    
    
    