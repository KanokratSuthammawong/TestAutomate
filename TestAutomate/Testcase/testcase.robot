*** Settings ***
Library     AppiumLibrary
Resource    ../../TestAutomate/common.robot
Resource    ../../TestAutomate/Page/minimalPage.robot
Resource    ../../TestAutomate/Keywords/minimalKeywords.robot

*** Test Cases ***
Verify Create Remind
    #==== Given ===== 
    Open My Application
    #==== When =====
    Go To Add To Do Item
    #==== Then =====
    Create Remind       Test

Verify Seeing
    #==== Given ===== 
    Open My Application
    #==== When =====
    Go To Setting
    #==== Then =====
    Settings

Verify About
    #==== Given ===== 
    Open My Application
    #==== When =====
    Go To About
    #==== Then =====
    About