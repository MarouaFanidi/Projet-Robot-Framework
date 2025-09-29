*** Settings ***
Library  SeleniumLibrary
Resource  ../Conf/setup.robot
Resource  ../Pages/SearchPage.robot
Resource  ../Pages/ProductName.robot
Test Setup  Ouvrir navigateur
Test Teardown  Fermer navigateur et capture ecran

*** Variables ***





*** Test Cases ***

Rechercher un produit en sélectionnant une catégorie correcte  #cas de test 1
    [Documentation]  ce cas de test verifie si un produit existe et verifie son prix
    [Tags]  RBF008
    GIVEN L'utilisateur a sur la page recherche du produit

    AND le produit recherché est affiché 

    WHEN il clique sur le bouton "Add to cart"

    THEN le panier affiche "1 item(s)" + le prix du produit

Rechercher un produit en sélectionnant une catégorie incorrecte  #cas de test 2
    [Documentation]  ce cas de test verifie si un produit n'existe pas 
    [Tags]  RBF009
    GIVEN L'utilisateur a ajouté deux produits au panier

    WHEN il supprime un des deux produit 

    THEN le produit est supprimé du panier instantanément

    AND le montant totale est mis à jour



*** Keywords ***
L'utilisateur a sur la page recherche du produit
    search 
    productName
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    Sleep  3s

le produit recherché est affiché 
    SeleniumLibrary.Page Should Contain Element  locator=//a[text()='iMac']

il clique sur le bouton "Add to cart"
    SeleniumLibrary.Click Element  locator=//div[@class="button-group"]/child::button[1]

le panier affiche "1 item(s)" + le prix du produit
    Sleep  5s                                                                   # this for loading page
    ${test}   SeleniumLibrary.Get Text  locator=//span[@id="cart-total"] 
    log  ${test}
    BuiltIn.Should Be Equal  first=${test}  second=1 item(s) - $122.00

L'utilisateur a ajouté deux produits au panier
    searchfirstProduct
    searchSecondProduct
    Sleep  3s  
    ${cart_total}    SeleniumLibrary.Get Text  locator=//span[@id="cart-total"]
    Log  ${cart_total}
    BuiltIn.Should Be Equal  first=${cart_total}  second=2 item(s) - $2,122.00        

il supprime un des deux produit 
    SeleniumLibrary.Click Element  locator=//div[@id="cart"]/child::button 
    SeleniumLibrary.Click Element  locator=//td[text()='$2,000.00']/following::button[1] 

le produit est supprimé du panier instantanément 
    Sleep  5s                                                                   
    ${test}   SeleniumLibrary.Get Text  locator=//span[@id="cart-total"] 
    log  ${test}
    BuiltIn.Should Be Equal  first=${test}  second=1 item(s) - $122.00

le montant totale est mis à jour
    SeleniumLibrary.Page Should Contain Element  locator=//td[text()='$122.00']







