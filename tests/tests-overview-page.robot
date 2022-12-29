*** Settings ***
Documentation   Overview Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/OverviewPage.robot

*** Variables ***

*** Test Cases ***
Validate the Checkout Overview page
     InventoryPage.Inventory page gets displayed
     Common.Add multiple items to cart and navigate to overview page
     OverviewPage.Overview page gets displayed
     OverviewPage.Payment information is displayed
     OverviewPage.Shipping information is displayed
     OverviewPage.Cost information is displayed
     OverviewPage.Finish button is displayed at the bottom of the page

Validate the Cost Information in the Overview page
     InventoryPage.Inventory page gets displayed
     Common.Add multiple items to cart and navigate to overview page
     OverviewPage.Overview page gets displayed
     OverviewPage.Sub Total cost is displayed correctly
     OverviewPage.Tax cost is displayed correctly
     OverviewPage.Total is displayed correctly

