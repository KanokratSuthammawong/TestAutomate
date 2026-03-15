*** Settings ***
Library     AppiumLibrary
Resource    ../../TestAutomate/Keywords/minimalKeywords.robot

*** Keywords ***
Go To Setting
    Click More Options
    Click Setting

Go To About
    Click More Options
    Click About

Go To Add To Do Item
    Click Add To Do Item

Create Remind
    [Arguments]    ${title}
    Validate UI Add To Do Item
    Click Switch Compat
    Validate UI Remind Me
    Input Title     ${title}
    Click Create To Do Item FAB
    Validate Item

Settings
    Validate UI Setting
    Click CheckBox

About
    Validate UI About