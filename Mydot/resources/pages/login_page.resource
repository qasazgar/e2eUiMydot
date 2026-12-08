*** Settings ***
Library    Browser

*** Variables ***

${IDENTIFIER_INPUT}
...      css=input[name="identifier"]
#...     input[name="identifier"]
#...    input[placeholder="شماره موبایل، ایمیل یا نام‌کاربری"]

${PASSWORD_INPUT}
...    input[placeholder="رمز عبور"]

${LOGIN_BUTTON}    xpath=//button[.//span[normalize-space(.)='ورود']]
#...    css=button:has-text("ورود")