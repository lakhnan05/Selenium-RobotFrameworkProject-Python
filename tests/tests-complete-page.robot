*** Settings ***
Documentation   Complete Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/CompletePage.robot
*** Variables ***

*** Test Cases ***
Validate the Checkout Complete page
     InventoryPage.Inventory page gets displayed
     Common.Add an item to cart and navigate to complete page
     CompletePage.Checkout Complete page should be displayed
     CompletePage.Order Successful message should be displayed
     CompletePage.Back Home button is displayed

Validate Navigation to Home page from Complete page
     InventoryPage.Inventory page gets displayed
     Common.Add an item to cart and navigate to complete page
     CompletePage.Checkout Complete page should be displayed
     CompletePage.Click on Back Home button
     InventoryPage.Inventory page gets displayed





