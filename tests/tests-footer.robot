*** Settings ***
Documentation   Footer Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/CartPage.robot
Resource        ../pageobjects/Footer.robot
Resource        ../pageobjects/Header.robot
Resource        ../pageobjects/YourInfoPage.robot
*** Variables ***

*** Test Cases ***
Validate Footer Section content in Inventory Page
    InventoryPage.Inventory page gets displayed
    Footer.Footer section is displayed

Validate Twitter Navigation from Footer Links from Inventory page
    InventoryPage.Inventory page gets displayed
    Footer.Click on Footer Link    Twitter
    Common.Page opened in new tab in the window     twitter.com/saucelabs
    Common.Close Child Window

Validate Facebook Navigation from Footer Links from Shopping cart page
    InventoryPage.Inventory page gets displayed
    Header.Click on shopping cart icon
    CartPage.Shopping cart page gets displayed
    Footer.Click on Footer Link    Facebook
    Common.Page opened in new tab in the window     https://www.facebook.com/saucelabs
    Common.Close Child Window

Validate LinkedIn Navigation from Footer Links from Checkout page
    InventoryPage.Inventory page gets displayed
    Header.Click on shopping cart icon
    CartPage.Shopping cart page gets displayed
    CartPage.Click on Checkout button
    YourInfoPage.Your information page gets displayed
    Footer.Click on Footer Link    LinkedIn
    Common.Page opened in new tab in the window     linkedin
    Common.Close Child Window