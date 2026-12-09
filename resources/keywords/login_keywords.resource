*** Settings ***
Resource    ../pages/login_page.resource
Variables    ../variables/environment.resource

Library     Browser

*** Keywords ***

Open Login Page
    Go To    ${MYDOT_BASE_URL}/login


Login With Credentials
    [Arguments]    ${username}    ${password}
    Wait For Elements State    ${IDENTIFIER_INPUT}    visible    timeout=10s

    Fill Text    ${IDENTIFIER_INPUT}    ${username}
    Fill Text    ${PASSWORD_INPUT}      ${password}
    Wait For Elements State    ${LOGIN_BUTTON}    visible    timeout=10s
    Click    ${LOGIN_BUTTON}
    Sleep  2

Verify User Is Logged In
    ${url}=    Get UrL
    Should Not Contain    ${url}    /login