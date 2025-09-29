*** Variables ***
${productname}  iMAC

${name_product}  MAC

${product2}  MacBook Pro


*** Keywords ***
productName
    SeleniumLibrary.Input Text  locator=//input[@id="input-search"]  text=${productname}
    Sleep  3s 


NomProduitCategorie
    SeleniumLibrary.Input Text  locator=//input[@id="input-search"]  text=${name_product}
    Sleep  3s 
    SeleniumLibrary.Click Element  locator=//select[@name="category_id"]
    SeleniumLibrary.Click Element  locator=//option[@value="0"] 
    Sleep  3s 

SecondProduct
    SeleniumLibrary.Input Text  locator=//input[@id="input-search"]  text=${product2}
    Sleep  3s 
    SeleniumLibrary.Click Element  locator=//select[@name="category_id"]
    SeleniumLibrary.Click Element  locator=//option[@value="0"] 
    Sleep  3s 

