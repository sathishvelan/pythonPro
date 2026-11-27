*** Settings ***
Library     RequestsLibrary

*** Variables   ***
${BASE_URL}     http://127.0.0.1:2002


***Keywords***
Create_API_Session
        Create Session      Equipment_API      ${BASE_URL}

*** Test Cases  ***
TC001_Test Get All Equipment
    Create_API_Session
    ${response}=    GET on Session     Equipment_API        /api/equipment
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}

TC002_Test Get one Equipment
    Create_API_Session
    ${response}=    GET on Session     Equipment_API        /api/equipment/101
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}
    ${data}=        Set Variable        ${response.json()}
    Should Be Equal As Integers     ${data}[0][id]    101
    Should Be Equal As Strings      ${data}[0][name]      Flight Control Unit
    Should Be Equal As Strings      ${data}[0][type]      FCU
    Should Be Equal As Strings      ${data}[0][status]      Operational
    