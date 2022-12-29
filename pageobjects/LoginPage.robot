*** Settings ***
Documentation   Login page pageobjects
Library         SeleniumLibrary

*** Variables ***
# locators
${logo}=                        css:div.login_logo
${user_name}=                   user-name
${user_password}=               password
${login_button}=                login-button
${bot_image}=                   css:.bot_column
${login_error_message}=         css:h3[data-test='error']
${login_error_message_x}=       css:.error-button
${login_form}=                  css:.login-box

# Expected Texts
${user_name_inline_text}=           Username
${user_password_inline_text}=       Password
${login_button_text}=               Login
${locked_out_message}=              Sorry, this user has been locked out.
${credential_not_match_message}=    Username and password do not match any user in this service

*** Keywords ***

Swags labs logo is present in the page
    Page Should Contain Element       ${logo}

Username text field is present in the page
    Page Should Contain Textfield       ${user_name}
    Element Attribute Value Should Be   ${user_name}    placeholder     ${user_name_inline_text}

Password text field is present in the page
    Page Should Contain Textfield       ${user_password}
    Element Attribute Value Should Be   ${user_password}        placeholder     ${user_password_inline_text}

Login Button is present in the page
    Page Should Contain Button          ${login_button}
    Element Attribute Value Should Be   ${login_button}    value     ${login_button_text}

Swags bot image is present in the page
    Page Should Contain Element       ${bot_image}

Fill out the logon credential
    [Arguments]    ${username}     ${password}
    Input Text      user-name       ${username}
    Input Password  password        ${password}
    Click Button    login-button

User locked out error message is displayed
    Element Should Be Visible       ${login_error_message}
    Element Should Contain          ${login_error_message}     ${locked_out_message}

Credential not match error message is displayed
    Element Should Be Visible       ${login_error_message}
    Element Should Contain          ${login_error_message}     ${credential_not_match_message}

Click on X button to close error message
    Click Button                    ${login_error_message_x}
    Element Should Not Be Visible   ${login_error_message}

Login Page is displayed
    Page Should Contain Element     ${login_form}

