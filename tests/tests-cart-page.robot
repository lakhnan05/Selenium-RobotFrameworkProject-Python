*** Settings ***
Documentation   Cart Page Test Suite.
Library         SeleniumLibrary
Test Setup      Login to Swag labs with valid credential
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/LoginPage.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/CartPage.robot
Resource        ../pageobjects/Header.robot
*** Variables ***

*** Test Cases ***
Validate the Cart page with an item
     InventoryPage.Inventory page gets displayed
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     Header.Click on shopping cart icon
     CartPage.Shopping cart page gets displayed
     CartPage.Quantity and Description headers gets displayed
     CartPage.No of items displayed in the cart should be    1
     Continue and Checkout button gets displayed at the bottom of the page

Validate the Continue button navigation in Cart Page
     InventoryPage.Inventory page gets displayed
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     Header.Click on shopping cart icon
     CartPage.Shopping cart page gets displayed
     CartPage.Click on Continue shopping button
     InventoryPage.Inventory page gets displayed

Validate the removal of items in the Cart Page
     InventoryPage.Inventory page gets displayed
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     InventoryPage.Add an item to the cart       Sauce Labs Backpack
     Header.Click on shopping cart icon
     Remove all items from the cart
     Shopping cart icon show no items in the cart

Validate the Product Information displayed for All Items in the cart page
     InventoryPage.Inventory page gets displayed
     InventoryPage.Add an item to the cart       Sauce Labs Bolt T-Shirt
     InventoryPage.Add an item to the cart       Sauce Labs Backpack
     Header.Click on shopping cart icon
     All product information should be displayed



