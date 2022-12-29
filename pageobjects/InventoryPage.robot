*** Settings ***
Documentation   Inventory page pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem
Library         string

*** Variables ***
#locators
${header_text}=             css:span.title
${sorting_dropdown}=        css:select[data-test='product_sort_container']
${Sorting_list}=            css:select.product_sort_container > option
${products}=                css:.inventory_item
${products_name}=           css:div.inventory_item_name
${products_desc}=           css:div.inventory_item_desc
${products_price}=          css:div.inventory_item_price
${add_to_cart_buttons}=     add-to-cart-sauce-labs-backpack
${remove_buttons}=          xpath://button[text()='Remove']
${cart_count}=              css:span.shopping_cart_badge

#Expected text
@{sorting_list_items}=          Name (A to Z)   Name (Z to A)   Price (low to high)     Price (high to low)
${add_to_cart_button_text}=     ADD TO CART
@{product_details}=

*** Keywords ***
Inventory page gets displayed
    Location Should Contain       inventory.html
    Page Should Contain Element   ${header_text}

Product list sorting drop down box should be displayed and list items matches
    Element Should Be Visible    ${sorting_dropdown}
    @{list_items}=  Get Webelements    ${Sorting_list}
    @{actual_items}=    Create List
    FOR    ${item}      IN   @{list_items}
        Append To List    ${actual_items}   ${item.text}
    END
    Lists Should Be Equal   ${actual_items}     ${sorting_list_items}

Product Lists should be displayed
    ${json}=    Get file    ../testdata/products.json
    ${product_list}=    Evaluate    json.loads('''${json}''')
    ${expected_count}=  Get Length    ${product_list}[products]
    ${actual_count}=    Get Element Count    ${products}
    Should Be Equal As Numbers  ${expected_count}   ${actual_count}

Get all Product Information displayed in the Inventory page
    ${index}=   Set Variable    1
    @{produts_list}=    Get Webelements    ${products}
    FOR     ${product}      IN      @{produts_list}
        &{obj}=     Create Dictionary
        Element Should Be Visible   css:.inventory_item:nth-child(${index}) .inventory_item_name
        ${name_value}=  Get Text    css:.inventory_item:nth-child(${index}) .inventory_item_name
        Element Should Be Visible   css:.inventory_item:nth-child(${index}) .inventory_item_desc
        ${desc_value}=  Get Text    css:.inventory_item:nth-child(${index}) .inventory_item_desc
        Element Should Be Visible   css:.inventory_item:nth-child(${index}) .inventory_item_price
        ${price_value}=  Get Text   css:.inventory_item:nth-child(${index}) .inventory_item_price
        ${modified_price}=  Remove String      ${price_value}      $
        ${modified_price}=  Convert To Number  ${modified_price}
        Set To Dictionary    ${obj}     name  ${name_value}   description   ${desc_value}   price   ${modified_price}
        Append To List  ${product_details}  ${obj}
        ${index}=   Evaluate    ${index}+1
    END
    Log    ${product_details}

Product Information displayed for each item should match
    ${json}=    Get file    ../testdata/products.json
    ${data}=    Evaluate    json.loads('''${json}''')
    @{products_list}=   Get From Dictionary	    ${data}     products
    Log    ${products_list}
    Log    ${product_details}
    Lists Should Be Equal       ${products_list}        ${product_details}

Add to cart button should be displayed for each item
    ${index}=   Set Variable    1
    @{produts_list}=    Get Webelements    ${products}
    FOR     ${product}      IN      @{produts_list}
        Element Should Be Visible   css:.inventory_item:nth-child(${index}) button
        Element Should Contain      css:.inventory_item:nth-child(${index}) button      ${add_to_cart_button_text}
        ${index}=   Evaluate    ${index}+1
    END

Add an item to the cart
    [Arguments]    ${item_name}
    @{products_names}=    Get Webelements    ${products_name}
    ${index}=   Set Variable    1
    FOR     ${name}      IN      @{products_names}
        IF    '${name.text}'=='${item_name}'
        Click Button    css:.inventory_item:nth-child(${index}) button
        BREAK
        END
        ${index}=   Evaluate    ${index}+1
    END
    Element Should Contain  css:.inventory_item:nth-child(${index}) button  REMOVE

Shopping cart icon shows no of items added to the cart
    ${rmv_button_count}=    Get Element Count    ${remove_buttons}
    ${items_count_cart}=    Get Text    ${cart_count}
    Should Be Equal As Integers     ${rmv_button_count}     ${items_count_cart}

Shopping cart icon show no items in the cart
    Page Should Not Contain Element    ${cart_count}

Remove the added item from the cart
     [Arguments]    ${item_name}
    @{products_names}=    Get Webelements    ${products_name}
    ${index}=   Set Variable    1
    FOR     ${name}      IN      @{products_names}
        IF  '${name.text}'=='${item_name}'
        Click Button    css:.inventory_item:nth-child(${index}) button
        BREAK
        END
        ${index}=   Evaluate    ${index}+1
    END
    Element Should Contain  css:.inventory_item:nth-child(${index}) button      ADD TO CART








