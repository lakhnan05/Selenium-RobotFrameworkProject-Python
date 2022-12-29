*** Settings ***
Documentation   Complete pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem
Library         string

*** Variables ***
#locators
${complete_header}=                   css:span.title
${complete_header_message}=           css:.complete-header
${complete_desc_message}=             css:.complete-text
${pony_img}=                          css:img[class='pony_express']
${back_home_button}=                  back-to-products

#Expected text
${complete_title_text}=    CHECKOUT: COMPLETE!
${header_message}=         THANK YOU FOR YOUR ORDER
${desc_message}=           Your order has been dispatched, and will arrive just as fast as the pony can get there!
${back_button_label}=      BACK HOME

*** Keywords ***
Checkout Complete page should be displayed
     Element Should Be Visible   ${complete_header}
     Location Should Contain     checkout-complete

Order Successful message should be displayed
    Element Text Should Be      ${complete_header}              ${complete_title_text}
    Element Should Be Visible   ${complete_header_message}
    Element Text Should Be      ${complete_header_message}      ${header_message}
    Element Should Be Visible   ${complete_desc_message}
    Element Text Should Be      ${complete_desc_message}        ${desc_message}
    Element Should Be Visible   ${pony_img}

Back Home button is displayed
    Element Should Be Visible   ${back_home_button}
    Element Text Should Be      ${back_home_button}        ${back_button_label}


Click on Back Home button
    Click Button    ${back_home_button}

