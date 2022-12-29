*** Settings ***
Documentation   Header pageobjects
Library         SeleniumLibrary
Library         Collections
Library         String
Library         OperatingSystem
Library         string

*** Variables ***
#locators
${menu_icon}=               react-burger-menu-btn
${menu_items}=              css:a.menu-item
${menu_x}=                  react-burger-cross-btn
${logo}=                    app_logo
${cart_icon}=               css:a.shopping_cart_link

#Expected text
@{menu_list_items}=     ALL ITEMS   ABOUT   LOGOUT  RESET APP STATE

*** Keywords ***
Click on menu icon
    Click Button        ${menu_icon}

Menu items displayed and list items matches
    Wait Until Element Is Visible      ${menu_items}
    @{menu_items}=  Get Webelements    ${menu_items}
    @{actual_items}=    Create List
    FOR    ${item}      IN   @{menu_items}
        Append To List    ${actual_items}   ${item.text}
    END
    Lists Should Be Equal   ${actual_items}     ${menu_list_items}

Click on X on the menu list
    Click Button        ${menu_x}

Click on menu item
    [Arguments]    ${item_name}
    Wait Until Element Is Visible       ${menu_items}
    Click Link    xpath://a[text()='${item_name}']

Logout from Swag Labs
    Click on menu icon
    Click on menu item  Logout

Logo should be displayed
    Element Should Be Visible    ${logo}

Shopping cart icon should be displayed
    Element Should Be Visible    ${cart_icon}

Click on shopping cart icon
    Click Link    ${cart_icon}
