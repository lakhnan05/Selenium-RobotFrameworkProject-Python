*** Settings ***
Documentation   Your Info page pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem


*** Variables ***
#locators
${overview_header}=     css:span.title
${item_price}=          css:div.inventory_item_price
${payment_info}=        xpath:(//div[@class='summary_info_label'])[1]
${payment_method}=      xpath:(//div[@class='summary_value_label'])[1]
${shipping_info}=       xpath:(//div[@class='summary_info_label'])[2]
${shipping_text}=       xpath:(//div[@class='summary_value_label'])[2]
${sub_total}=           css:div.summary_subtotal_label
${tax}=                 css:div.summary_tax_label
${total}=               css:div.summary_total_label
${finish_button}=       finish


#Expected text
${payment_info_text}=           Payment Information:
${payment_method_value}=        SauceCard #31337
${shipping_info_text}=          Shipping Information:
${shipping_message_text}=       FREE PONY EXPRESS DELIVERY!
${sub_total_label}=             Item total: $
${tax_label}=                   Tax: $
${total_label}=                 Total: $
${finish_button_text}=          FINISH

*** Keywords ***
Overview page gets displayed
    Location Should Contain       checkout-step-two.html
    Page Should Contain Element   ${overview_header}

Click on finish button
    Click Button    ${finish_button}

Payment information is displayed
    Element Should Be Visible    ${payment_info}
    Element Should Contain       ${payment_info}        ${payment_info_text}
    Element Should Be Visible    ${payment_method}
    Element Should Contain       ${payment_method}      ${payment_method_value}
Shipping information is displayed
    Element Should Be Visible    ${shipping_info}
    Element Should Contain       ${shipping_info}        ${shipping_info_text}
    Element Should Be Visible    ${shipping_text}
    Element Should Contain       ${shipping_text}        ${shipping_message_text}

Cost information is displayed
     Element Should Be Visible    ${sub_total}
     Element Should Contain       ${sub_total}          ${sub_total_label}
     Element Should Be Visible    ${tax}
     Element Should Contain       ${tax}                ${tax_label}
     Element Should Be Visible    ${total}
     Element Should Contain       ${total}              ${total_label}


Finish button is displayed at the bottom of the page
    Element Should Be Visible    ${finish_button}
    Element Should Contain       ${finish_button}        ${finish_button_text}

Sub Total cost is displayed correctly
    ${sum}=     Set Variable    0
    @{item_cost}=   Get Webelements     ${item_price}
    FOR     ${cost}     IN      @{item_cost}
        ${cost_value}=   Remove String      ${cost.text}    $
        ${value}=       Convert To Number   ${cost_value}
        ${sum}=     Evaluate    ${sum}+${value}
    END
    Element Should Contain       ${sub_total}        ${sum}
    Set Global Variable    ${sum}
Tax cost is displayed correctly
    ${tax_value}=   Evaluate    ${sum}*0.08
    ${tax_value}=   Convert To Number   ${tax_value}    2
    Element Should Contain       ${tax}     ${tax_value}
    Set Global Variable    ${tax_value}
Total is displayed correctly
    ${total_value}=     Evaluate    ${sum}+${tax_value}
    ${total_value}=   Convert To Number   ${total_value}    2
    Element Should Contain       ${total}     ${total_value}
