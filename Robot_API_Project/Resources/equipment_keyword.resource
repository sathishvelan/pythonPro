*** Settings ***
Library     RequestsLibrary

*** Variables   ***
${BASE_URL}     http://127.0.0.1:2002


***Keywords***
Create_API_Session
        Create Session      Equipment_API      ${BASE_URL}

Get All Equipment
    ${response}=    GET on Session     Equipment_API        /api/equipment      expected_status=200
    RETURN      ${response}

Get Equipment by ID
    [Arguments]     ${equipment_id}        ${expected_status}
    ${response}=    GET on Session     Equipment_API        /api/equipment/${equipment_id}      expected_status=${expected_status}
    RETURN      ${response}