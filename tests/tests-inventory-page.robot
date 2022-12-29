*** Settings ***
Documentation   Inventory page Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/LoginPage.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/CartPage.robot
*** Variables ***


*** Test Cases ***
Validate Product Lists in the Inventory page
    InventoryPage.Inventory page gets displayed
    InventoryPage.Product list sorting drop down box should be displayed and list items matches
    InventoryPage.Product Lists should be displayed

Validate the Products details in the Inventory page
    InventoryPage.Inventory page gets displayed
    InventoryPage.Get all Product Information displayed in the Inventory page
    InventoryPage.Product Information displayed for each item should match
    InventoryPage.Add to cart button should be displayed for each item

Validate the addition of an item to the cart from the Inventory page
    InventoryPage.Inventory page gets displayed
    InventoryPage.Add an item to the cart       Sauce Labs Bike Light
    Shopping cart icon shows no of items added to the cart

Validate the remove of an item from the cart from the Inventory page
    InventoryPage.Inventory page gets displayed
    InventoryPage.Add an item to the cart       Sauce Labs Bike Light
    Shopping cart icon shows no of items added to the cart
    Remove the added item from the cart         Sauce Labs Bike Light
    Shopping cart icon show no items in the cart




