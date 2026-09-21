*** Settings ***
Library    Browser

*** Variables ***

${IDENTIFIER_INPUT}
...    input[placeholder="Mobile number, email, or username"]

${PASSWORD_INPUT}
...    input[placeholder="Password"]

${LOGIN_BUTTON}
...    button:has-text("Login")