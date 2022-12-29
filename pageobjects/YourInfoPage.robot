*** Settings ***
Documentation   Your Info page pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem


*** Variables ***
#locators
${your_info_header}=    css:span.title
${fname_textbox}=       first-name
${lname_textbox}=       last-name
${zip_textbox}=         postal-code
${cancel_button}=       cancel
${continue_button}=     continue
${error}=               css:h3[data-test='error']
${error_x_button}=      css:.error-button


#Expected text
${fname_inline_text}=           First Name
${lname_inline_text}=           Last Name
${zip_inline_text}=             Zip/Postal Code
${continue_button_text}=        Continue
${cancel_button_text}=          CANCEL


*** Keywords ***
Your information page gets displayed
    Location Should Contain       checkout-step-one.html
    Page Should Contain Element   ${your_info_header}

Click on cancel button
    Click Button    ${cancel_button}

Click on Continue button
    Click Button    ${continue_button}

Checkout information form is displayed
    Element Should Be Visible           ${fname_textbox}
    Element Attribute Value Should Be   ${fname_textbox}    placeholder     ${fname_inline_text}
    Element Should Be Visible           ${lname_textbox}
    Element Attribute Value Should Be   ${lname_textbox}    placeholder     ${lname_inline_text}
    Element Should Be Visible           ${zip_textbox}
    Element Attribute Value Should Be   ${zip_textbox}      placeholder     ${zip_inline_text}

Cancel and continue button is displayed
    Element Should Be Visible           ${cancel_button}
    Element Text Should Be              ${cancel_button}      ${cancel_button_text}
    Element Should Be Visible           ${continue_button}
    Element Attribute Value Should Be   ${continue_button}    value           ${continue_button_text}

Error Message is displayed for
    [Arguments]    ${field_name}
    Element Should Be Visible           ${error}
    ${text}=    Replace String  Error: field is required        field       ${field_name}
    Element Text Should Be              ${error}        ${text}

Fill in the text box in the your information page
    [Arguments]     ${field_name}   ${value}
    IF    '${field_name}'=='First Name'
        Input Text      ${fname_textbox}    ${value}
    ELSE IF    '${field_name}'=='Last Name'
        Input Text      ${lname_textbox}    ${value}
    ELSE
        Input Text      ${zip_textbox}      ${value}
    END

Close the error message in the your information page
    Click button      ${error_x_button}

Error message is not displayed in the your information page
    Element Should Not Be Visible       ${error}

Validate error message for
    [Arguments]    ${field_name}
    Click on Continue button
    Error Message is displayed for     ${field_name}
    Close the error message in the your information page
    Error message is not displayed in the your information page

Fill in the checkout form in your information page
    [Arguments]    ${fname}     ${lname}        ${zip}
    Input Text      ${fname_textbox}    ${fname}
    Input Text      ${lname_textbox}    ${lname}
    Input Text      ${zip_textbox}      ${zip}




