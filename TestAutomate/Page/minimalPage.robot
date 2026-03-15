*** Settings ***
Library     AppiumLibrary
Resource    ../../TestAutomate/common.robot

*** Variables ***
${btnBack}                              accessibility_id=Navigate up
${txtTitle}                             xpath=//android.widget.TextView[@text="Minimal"]
${icoMoreOptions}                       accessibility_id=More options
${imgView}                              xpath=//android.widget.LinearLayout[@resource-id="${appPackage}:id/toDoEmptyView"]/android.widget.ImageView
${txtView}                              xpath=//android.widget.TextView[@text="You don't have any todos"]
${iocAddToDoItemFAB}                    xpath=//android.widget.ImageView[@resource-id="${appPackage}:id/addToDoItemFAB"]

#More Options       
${btnSetting}                           xpath=//android.widget.TextView[@resource-id="${appPackage}:id/title" and @text="Settings"]
${btnAbout}                             xpath=//android.widget.TextView[@resource-id="${appPackage}:id/title" and @text="About"]

#Item
${home.lbnListItem}                     id=${appPackage}:id/listItemLinearLayout
${home.icoView}                         id=${appPackage}:id/toDoListItemColorImageView
${home.txtItem}                         id=${appPackage}:id/toDoListItemTextview

#Setting        
${setting.txtTitle}                     xpath=//android.widget.TextView[@resource-id="android:id/title"]
${setting.txtsummary}                   xpath=//android.widget.TextView[@resource-id="android:id/summary"]
${setting.checkBox}                     class=android.widget.CheckBox

#About
${about.txtTitle}                       xpath=//(//android.widget.TextView[@text="Minimal"])[1]
${about.imgView}                        xpath=//android.widget.ImageView[@resource-id="${appPackage}:id/aboutImageView"]
${about.txtTitleDetail}                 xpath=//(//android.widget.TextView[@text="Minimal"])[2]
${about.txtAboutVersionTextView}        xpath=//android.widget.TextView[@resource-id="${appPackage}:id/aboutVersionTextView"]
${about.txtDetail1}                     xpath=//android.widget.TextView[@text="Made by Avjinder"]
${about.txtDetail2}                     xpath=//android.widget.TextView[@text="You can contact me at"]
${about.txtAboutContactMe}              xpath=//android.widget.TextView[@resource-id="${appPackage}:id/aboutContactMe"]
 
#Create To Do Item FAB
${addItem.txtTitle}                     class=bi
${addItem.txtInputTitle}                id=${appPackage}:id/userToDoEditText
${addItem.btnAdd}                       id=${appPackage}:id/makeToDoFloatingActionButton
${addItem.icoImg}                       id=${appPackage}:id/userToDoReminderIconImageButton
${addItem.txtRemindMe}                  id=${appPackage}:id/userToDoRemindMeTextView
${addItem.btnSwitchCompat}              id=${appPackage}:id/toDoHasDateSwitchCompat
    
#Remind Me
${remind.txtToDoDate}                   id=${appPackage}:id/newTodoDateEditText
${remind.icon}                          xpath=//android.widget.TextView[@text="@"]
${remind.txtToDoTime}                   id=${appPackage}:id/newTodoTimeEditText
${remind.txtToDoDateTimeReminder}       id=${appPackage}:id/newToDoDateTimeReminderTextView

*** Keywords ***
Click Add To Do Item
    Wait Until Element Is Visible           ${iocAddToDoItemFAB}      
    Click Element                           ${iocAddToDoItemFAB}

Click More Options
    Wait Until Element Is Visible           ${icoMoreOptions}
    Click Element                           ${icoMoreOptions}

Click Setting
    Wait Until Element Is Visible           ${btnSetting}
    Click Element                           ${btnSetting}

Click CheckBox
    Wait Until Element Is Visible           ${setting.checkBox}
    Click Element                           ${setting.checkBox}

Click About
    Wait Until Element Is Visible           ${btnAbout}
    Click Element                           ${btnAbout}

Click Back button
    Wait Until Element Is Visible           ${btnBack}
    Click Element                           ${btnBack}    

Click Switch Compat
    Wait Until Element Is Visible           ${addItem.btnSwitchCompat}
    Click Element                           ${addItem.btnSwitchCompat}

Click Create To Do Item FAB
    Wait Until Element Is Visible           ${addItem.btnAdd}
    Click Element                           ${addItem.btnAdd}

Input Title 
    [Arguments]    ${title}
    Wait Until Element Is Visible           ${addItem.txtInputTitle}        timeout=10s
    Input Text                              ${addItem.txtInputTitle}        ${title}

Validate UI Home Page
    Wait Until Element Is Visible           ${txtTitle}                          
    Wait Until Element Is Visible           ${icoMoreOptions}       
    Wait Until Element Is Visible           ${imgView}          
    Wait Until Element Is Visible           ${txtView}          
    Wait Until Element Is Visible           ${iocAddToDoItemFAB}

Validate UI More Options
    Wait Until Element Is Visible           ${btnSetting} 
    Wait Until Element Is Visible           ${btnAbout}   

Validate UI Setting
    Wait Until Element Is Visible           ${setting.txtTitle}  
    Wait Until Element Is Visible           ${setting.txtsummary}
    Wait Until Element Is Visible           ${setting.checkBox}      

Validate UI About
    Wait Until Element Is Visible           ${about.txtTitle}                
    Wait Until Element Is Visible           ${about.imgView}                 
    Wait Until Element Is Visible           ${about.txtTitleDetail}          
    Wait Until Element Is Visible           ${about.txtAboutVersionTextView} 
    Wait Until Element Is Visible           ${about.txtDetail1}              
    Wait Until Element Is Visible           ${about.txtDetail2}              
    Wait Until Element Is Visible           ${about.txtAboutContactMe}  

Validate UI Add To Do Item
    Wait Until Element Is Visible           ${btnBack}
    Element Text Should Be                  ${addItem.txtTitle}             Title
    Wait Until Element Is Visible           ${addItem.txtInputTitle}   
    Wait Until Element Is Visible           ${addItem.btnAdd}          
    Wait Until Element Is Visible           ${addItem.icoImg}          
    Element Text Should Be                  ${addItem.txtRemindMe}          Remind Me
    Wait Until Element Is Visible           ${addItem.btnSwitchCompat}

Validate UI Remind Me
    Wait Until Element Is Visible           ${remind.txtToDoDate}            
    Wait Until Element Is Visible           ${remind.icon}                     
    Wait Until Element Is Visible           ${remind.txtToDoTime}            
    Wait Until Element Is Visible           ${remind.txtToDoDateTimeReminder}

Validate Item
   Wait Until Element Is Visible            ${home.lbnListItem}
   Wait Until Element Is Visible            ${home.icoView}    
   Wait Until Element Is Visible            ${home.txtItem}    