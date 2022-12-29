*** Settings ***
Documentation   Cart page pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem


*** Variables ***
#locators
${cart_header}=         css:span.title
${qty_label}=           css:div.cart_quantity_label
${desc_label}=          css:div.cart_desc_label
${cart_items}=          css:div.cart_item
${cart_qty}=            css:div.cart_quantity
${item_title}=          css:div.cart_item_label a
${item_desc}=           css:div.inventory_item_desc
${item_price}=          css:div.inventory_item_price
${remove_buttons}=      css:div.cart_item_label button
${continue_shop_button}=     continue-shopping
${checkout_button}=     checkout


#Expected text
${cart_hearder_text}=           YOUR CART
${qty_label_text}=              QTY
${desc_label_text}=             DESCRIPTION
${rmv_button_text}=             REMOVE
${continue_shop_button_text}=   CONTINUE SHOPPING
${Checkout_button_text}=        CHECKOUT


*** Keywords ***
Shopping cart page gets displayed
    Location Should Contain       cart.html
    Page Should Contain Element   ${cart_header}

Click on Checkout button
    Click Button    ${checkout_button}

Click on Continue shopping button
    Click Button    ${continue_shop_button}

Quantity and Description headers gets displayed
    Element Should Be Visible   ${qty_label}
    Element Text Should Be    ${qty_label}      ${qty_label_text}
    Element Should Be Visible   ${desc_label}
    Element Text Should Be    ${desc_label}     ${desc_label_text}

No of items displayed in the cart should be
    [Arguments]    ${items_count}
    Element Should Be Visible   ${cart_items}
    ${count}=    Get Element Count    ${cart_items}
    ${icount}=  Convert To Number   ${items_count}
    Should Be Equal As Numbers  ${count}    ${icount}

Continue and Checkout button gets displayed at the bottom of the page
    Element Should Be Visible   ${continue_shop_button}
    Element Text Should Be      ${continue_shop_button}      ${continue_shop_button_text}
    Element Should Be Visible   ${checkout_button}
    Element Text Should Be      ${checkout_button}      ${checkout_button_text}

Remove all items from the cart
    @{buttons}=   Get Webelements    ${remove_buttons}
    FOR    ${button}    IN      @{buttons}
    Click Button    ${button}
    END

All product information should be displayed
     ${index}=  Set Variable    1
     @{items}=   Get Webelements    ${cart_items}
     FOR    ${item}     IN      @{items}
     Element Should Be Visible  xpath:(//div[@class='inventory_item_name'])[${index}]
     Element Should Be Visible  xpath:(//div[@class='inventory_item_desc'])[${index}]
     Element Should Be Visible  xpath:(//div[@class='cart_quantity'])[${index}]
     Element Text Should Be     xpath:(//div[@class='cart_quantity'])[${index}]      1
     Element Should Be Visible  xpath:(//div[@class='inventory_item_price'])[${index}]
     ${index}=  Evaluate    ${index}+1
     END



