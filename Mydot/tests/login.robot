*** Settings ***

Resource    ../Mydot/resources/common.resource
Resource    ../Mydot/resources/keywords/login_keywords.resource
Variables   ../Mydot/variables/environment.py

Suite Setup       Open MyDot
Suite Teardown    Close MyDot

*** Test Cases ***

MD-UI-LOGIN-001 - Login With Valid Credentials
    [Tags]    login    smoke    critical

    Open Login Page

    Login With Credentials
    ...    ${MYDOT_USERNAME}
    ...    ${MYDOT_PASSWORD}

    Verify User Is Logged In


MD-UI-LOGIN-002 - Login With Incorrect Password
    [Tags]    login    negative

    Open Login Page

    Login With Credentials
    ...    ${MYDOT_USERNAME}
    ...    WrongPassword123!

    ${url}=    Get Url

    Should Contain    ${url}    /login


MD-UI-LOGIN-003 - Login With Empty Fields
    [Tags]    login    validation

    Open Login Page

    Click    ${LOGIN_BUTTON}

    Get Element States
    ...    ${IDENTIFIER_INPUT}
    ...    contains
    ...    visible