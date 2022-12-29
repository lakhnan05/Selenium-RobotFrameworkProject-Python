*** Settings ***
Documentation   Commonly used pageobjects
Library         SeleniumLibrary
Resource        ../pageobjects/LoginPage.robot
Resource        ../pageobjects/Header.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/YourInfoPage.robot
Resource        ../pageobjects/OverviewPage.robot
Resource        ../pageobjects/CartPage.robot

*** Variables ***
${url}=                 https://www.saucedemo.com/
${page_title}=          Swag Labs
${browser_name}         chrome

*** Keywords ***
open browser session with url
    Open Browser      ${url}    ${browser_name}
    Title Should Be   ${page_title}

Close browser session
    Close Browser

Login to Swag labs with valid credential
    open browser session with url
    LoginPage.Fill out the logon credential     standard_user     secret_sauce

Page opened in new tab in the window
    [Arguments]    ${page_title_text}
    Switch Window    NEW
    Location Should Contain      ${page_title_text}

Close Child Window
    Close Window
    Switch Window    MAIN

Add an item to cart and navigate to complete page
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     Header.Click on shopping cart icon
     CartPage.Shopping cart page gets displayed
     CartPage.Click on Checkout button
     YourInfoPage.Your information page gets displayed
     YourInfoPage.Fill in the checkout form in your information page    Test    User    23231
     YourInfoPage.Click on Continue button
     OverviewPage.Overview page gets displayed
     OverviewPage.Click on finish button

Add multiple items to cart and navigate to overview page
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     InventoryPage.Add an item to the cart       Sauce Labs Bike Light
     Header.Click on shopping cart icon
     CartPage.Shopping cart page gets displayed
     CartPage.Click on Checkout button
     YourInfoPage.Your information page gets displayed
     YourInfoPage.Fill in the checkout form in your information page    Test    User    23231
     YourInfoPage.Click on Continue button

Add an item to cart and navigate to your information page
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     Header.Click on shopping cart icon
     CartPage.Shopping cart page gets displayed
     CartPage.Click on Checkout button