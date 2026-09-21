*** Settings ***
Resource    ../pages/login_page.resource
Library     Browser

*** Keywords ***

Open Login Page
    Go To    ${MYDOT_BASE_URL}/login


Login With Credentials
    [Arguments]    ${username}    ${password}

    Fill Text    ${IDENTIFIER_INPUT}    ${username}
    Fill Text    ${PASSWORD_INPUT}      ${password}

    Click    ${LOGIN_BUTTON}


Verify User Is Logged In
    ${url}=    Get Url
    Should Not Contain    ${url}    /login