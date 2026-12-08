*** Settings ***
Library    Browser
Variables    ../variables/environment.resource

*** Keywords ***

Open MyDot
    New Browser    chromium    headless=${FALSE}
    New Context    viewport={'width': 1920, 'height': 1080}
    New Page    ${MYDOT_BASE_URL}
Close MyDot
    Close Browser