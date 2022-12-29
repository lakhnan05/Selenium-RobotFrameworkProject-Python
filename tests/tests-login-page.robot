*** Settings ***
Documentation   Login Page Test Suite
Library         SeleniumLibrary
Test Setup      Open browser session with url
Test Teardown   Close browser session
Resource        ../pageobjects/Common.robot
Resource        ../pageobjects/LoginPage.robot
Resource        ../pageobjects/InventoryPage.robot
Resource        ../pageobjects/Header.robot

*** Variables ***

${valid_username}=          standard_user
${locked_username}=         locked_out_user
${invalid_username}=        tester
${valid_password}=          secret_sauce
${invalid_password}=        123456

*** Test Cases ***

Validate Login Page content
    LoginPage.Swags labs logo is present in the page
    LoginPage.Username text field is present in the page
    LoginPage.Password text field is present in the page
    LoginPage.Login Button is present in the page
    LoginPage.Swags bot image is present in the page

Validate Successful Login into Swag Labs
    LoginPage.Fill out the logon credential     ${valid_username}     ${valid_password}
    InventoryPage.Inventory page gets displayed
    Header.Logout from Swag Labs

Validate Unsuccessful Login with locked out user
    LoginPage.Fill out the logon credential     ${locked_username}     ${valid_password}
    LoginPage.User locked out error message is displayed
    Click on X button to close error message

Validate Unsuccessful Login with Invalid Credential
    LoginPage.Fill out the logon credential     ${valid_username}     ${invalid_password}
    LoginPage.Credential not match error message is displayed
    LoginPage.Click on X button to close error message




