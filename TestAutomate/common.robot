*** Settings ***
Library    AppiumLibrary

*** Variables ***
${appPackage}       com.avjindersinghsekhon.minimaltodo
${btnOk}            xpath=//android.widget.Button[@resource-id="android:id/button1"]

*** Keywords ***
Open My Application
    Open Application    http://localhost:4723  
    ...    platformName=Android  
    ...    deviceName=emulator-5554    
    ...    appPackage=${appPackage}
    ...    appActivity=com.example.avjindersinghsekhon.toodle.MainActivity   
    ...    automationName=UIAutomator2
    ...    app=/Users/kanokrat.sut/Downloads/app-release.apk   

    Wait Until Element Is Visible       ${btnOk}
    Click Element                       ${btnOk}