*** Settings ***
Documentation   Footer pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem
Library         string

*** Variables ***
#locators
${footer_links}             css:ul.social > li
${footer_text}              css:div.footer_copy
${footer_bot_image}         css:footer > img

#Expected text
${footer_content}=         © 2022 Sauce Labs. All Rights Reserved. Terms of Service | Privacy Policy

*** Keywords ***
Footer section is displayed
    Element Should Be Visible   ${footer_links}
    Element Should Be Visible   ${footer_text}
    Element Text Should Be      ${footer_text}      ${footer_content}
    Element Should Be Visible   ${footer_bot_image}

Click on Footer Link
    [Arguments]    ${social_link_name}
    Click Link    xpath://a[text()='${social_link_name}']

