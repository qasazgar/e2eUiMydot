*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/keywords/login_keywords.resource
Variables    ../variables/environment.resource

Test Setup       Open MyDot
Test Teardown    Close MyDot
***Variables***

${MYDOT_BASE_URL}     https://mydot-stage.dpsb.ir/
${MYDOT_USERNAME}     sazgar3
${MYDOT_PASSWORD}     Ahmad@123
${MYDOT_PASS}    Ahmad@1234
${MYDOT_PASS}       Admin1
*** Test Cases ***

MD-UI-LOGIN-001 - Login With Valid Credentials
    [Tags]    login    smoke    critical
    Login With Credentials
    ...     ${MYDOT_USERNAME}  
    ...     ${MYDOT_PASSWORD}
MD-UI-LOGIN-002 - Login With Incorrect Password
    [Tags]    login    negative
    Login With Credentials
    ...    ${MYDOT_USERNAME}
    ...    09127988405



