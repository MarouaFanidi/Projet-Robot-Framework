*** Keywords ***

search 
    SeleniumLibrary.Click Element  locator=//button[@class="btn btn-default btn-lg"]
    Sleep  3s
    SeleniumLibrary.Page Should Contain Element  locator=//h1[text()='Search']

searchfirstProduct
    SeleniumLibrary.Click Element  locator=//button[@class="btn btn-default btn-lg"]
    Sleep  3s
    SeleniumLibrary.Page Should Contain Element  locator=//h1[text()='Search']
    productName
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    SeleniumLibrary.Page Should Contain Element  locator=//a[text()='iMac']
    SeleniumLibrary.Click Element  locator=//div[@class="button-group"]/child::button[1]

searchSecondProduct
    SecondProduct
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    SeleniumLibrary.Page Should Contain Element  locator=//a[text()='MacBook Pro']
    SeleniumLibrary.Click Element  locator=//div[@class="button-group"]/child::button[1]
