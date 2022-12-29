*** Settings ***
Documentation   Your Information Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/YourInfoPage.robot
*** Variables ***

*** Test Cases ***
Validate the Checkout Your Information page
     InventoryPage.Inventory page gets displayed
     Common.Add an item to cart and navigate to your information page
     YourInfoPage.Your information page gets displayed
     YourInfoPage.Checkout information form is displayed
     YourInfoPage.Cancel and continue button is displayed

Validate Error message in the Your Information page
     InventoryPage.Inventory page gets displayed
     Add an item to cart and navigate to your information page
     Validate error message for     First Name
     Fill in the text box in the your information page      First Name      Test
     Validate error message for     Last Name
     Fill in the text box in the your information page      Last Name       User
     Validate error message for     Postal Code

