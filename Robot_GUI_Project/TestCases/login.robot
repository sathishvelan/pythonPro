${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
Call Method    ${options}    add_experimental_option    detach    ${True}
Open Browser    ${URL}    ${BROWSER}    options=${options}

***Settings***
Library    SeleniumLibrary

***Variables***
${URL}    https://www.amazon.in/
${BROWSER}    Chrome   

*** Test Cases ***
TC1_Open Amazon
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    #aria-label    Amazon.in
    Sleep   10s
    Input Text    id=twotabsearchtextbox    phones under 20000
    Sleep   10s
    #Press Keys    id=twotabsearchtextbox    ENTER
    Click Element       id=nav-search-submit-button
    Sleep   15s
