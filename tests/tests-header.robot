*** Settings ***
Documentation   Header Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/CartPage.robot
Resource        ../pageobjects/Header.robot
*** Variables ***

*** Test Cases ***
Validate Header Section content in Inventory Page
    InventoryPage.Inventory page gets displayed
    Header.Click on menu icon
    Header.Menu items displayed and list items matches
    Header.Click on X on the menu list
    Header.Shopping cart icon should be displayed

Validate Header Section content in Shopping cart Page
    InventoryPage.Inventory page gets displayed
    Header.Click on shopping cart icon
    CartPage.Shopping cart page gets displayed
    Header.Click on menu icon
    Header.Menu items displayed and list items matches
    Header.Click on X on the menu list
    Header.Shopping cart icon should be displayed