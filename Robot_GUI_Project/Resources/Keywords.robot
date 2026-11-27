***Settings***
Library    SeleniumLibrary

***Variables***
${URL}    https://www.google.com/
${BROWSER}    Chrome   

*** Test Cases ***
TC1_Open Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    Google