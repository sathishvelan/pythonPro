*** Settings ***
Library     RequestsLibrary

*** Variables   ***
${BASE_URL}     http://127.0.0.1:2002

*** Test Cases  ***
TC001_Test Get All Equipment
    Create Session  Equipment_API      ${BASE_URL}
    ${response}=    GET on Session     Equipment_API        /api/equipment
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}

TC002_Test Get one Equipment
    Create Session  Equipment_API      ${BASE_URL}
    ${response}=    GET on Session     Equipment_API        /api/equipment/103
    Should Be Equal As Integers    ${response.status_code}    200
    Log To Console    ${response.json()}