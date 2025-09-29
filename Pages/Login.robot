*** Keywords ***

login 
    SeleniumLibrary.Click Element  locator=//a[@title="My Account"]
    Sleep  3s  
    SeleniumLibrary.Click Element  locator=//a[text()="Login"]
    Sleep  3s
    SeleniumLibrary.Page Should Contain Element  locator=//input[@type="submit"] 

invalideEmailPassword
    [Arguments]  ${email_ivalide}   ${password_invalide} 
    SeleniumLibrary.Input Text  locator=//input[@id="input-email"]  text=${email_ivalide}
    SeleniumLibrary.Input Text  locator=//input[@id="input-password"]  text=${password_invalide} 
    Sleep   3s