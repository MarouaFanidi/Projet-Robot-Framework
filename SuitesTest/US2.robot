*** Settings ***
library  SeleniumLibrary
Resource  ../Conf/setup.robot 
Resource  ../Pages/SearchPage.robot 
Resource  ../Pages/ProductName.robot 
Test Setup  Ouvrir navigateur
Test Teardown  Fermer navigateur et capture ecran

*** Variables *** 





*** Test Cases ***

 	
Verifier la naviguation à la page "Search" depuis la page d'accueil  #cas 1
    [Documentation]  ce cas de test verifie la naviguation à la page "Search"  
    [Tags]  RBF004  
    GIVEN L'utilisateur est sur la page d'accueil 

    WHEN il clique sur l'icône de recherche

    THEN l'utilisateur est redirigé vers la page "Search"

    AND l'url de le page contient le nom "/Search"


Rechercher un produit en sélectionnant la catégorie qui lui correspond  #cas 2
    [Documentation]  ce cas de test verifie si un produit existe
    [Tags]  RBF005
    GIVEN L'utilisateur est sur la page de recherche avec catégorie correcte

    WHEN il entre le nom du produit 

    AND sélectionne sa catégorie

    AND clique sur le bouton "Search"

    THEN le produit est bien affiché sur les résultats de la recherche


Rechercher un produit en sélectionnant une catégorie incorrecte  #cas 3
    [Documentation]  ce cas de test verifie si un produit n'existe pas 
    [Tags]  RBF006
    GIVEN L'utilisateur est sur la page de recherche avec catégorie incorrecte

    WHEN il entre le nom du produit "iMAC"

    AND sélectionne une catégorie incorrecte

    AND clique sur le bouton "Search" pour rechercher

    THEN le produit n'est pas affiché

    AND un texte "There is no product that matches the search criteria." s'affiche sur la page


Vérifier l'affichage des produits recherchés avec la vue "List" et la vue "Grid"
    [Tags]  RBF007
    GIVEN L'utilisateur a fait la recherche avec un nom de produit

    AND la page affiche les nombres de produits sous la vue "Grid"

    WHEN il modifie la vue d'affichage des produits affichés pour la vue "List"

    THEN les mêmes produits sont affichés


*** Keywords *** 
L'utilisateur est sur la page d'accueil
    SeleniumLibrary.Page Should Contain Element  locator=//div[@id="slideshow0"]
    Sleep  3s

il clique sur l'icône de recherche
    SeleniumLibrary.Click Element  locator=//button[@class="btn btn-default btn-lg"]
    Sleep  3s

l'utilisateur est redirigé vers la page "Search"
    SeleniumLibrary.Page Should Contain Element  locator=//h1[text()='Search']

l'url de le page contient le nom "/Search"
    ${url_search}   SeleniumLibrary.Get Location 
    Log  ${url_search} 
    BuiltIn.Should Contain  container=${url_search}   item=search
    BuiltIn.Should Be Equal  first=${url_search}  second=https://tutorialsninja.com/demo/index.php?route=product/search
    Sleep  3s

L'utilisateur est sur la page de recherche avec catégorie correcte
    search  

il entre le nom du produit
    SeleniumLibrary.Input Text  locator=//input[@id="input-search"]  text=${productname}
    Sleep  3s 

sélectionne sa catégorie 
    SeleniumLibrary.Click Element  locator=//select[@name="category_id"]
    Sleep  3s 
    SeleniumLibrary.Click Element  locator=//option[@value="27"] 
    Sleep  3s  

clique sur le bouton "Search"
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    Sleep  3s  

le produit est bien affiché sur les résultats de la recherche
    SeleniumLibrary.Page Should Contain Element  locator=//h1[text()='Search - iMAC'] 
    SeleniumLibrary.Page Should Contain Element  locator=//div[@class="product-thumb"]
    Sleep  3s 

L'utilisateur est sur la page de recherche avec catégorie incorrecte
    search 

il entre le nom du produit "iMAC"
    productName

sélectionne une catégorie incorrecte
    SeleniumLibrary.Click Element  locator=//select[@name="category_id"]
    Sleep  3s 
    SeleniumLibrary.Click Element  locator=//option[@value="47"] 
    Sleep  3s  

clique sur le bouton "Search" pour rechercher
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    Sleep  3s 

le produit n'est pas affiché
    SeleniumLibrary.Page Should Contain Element  locator=//div[@id="content"]  

un texte "There is no product that matches the search criteria." s'affiche sur la page
    SeleniumLibrary.Page Should Contain Element  locator=//p[contains(text(), 'There is no product')]

L'utilisateur a fait la recherche avec un nom de produit
    search 
    NomProduitCategorie
    SeleniumLibrary.Click Element  locator=//input[@type="button"]
    Sleep  3s  

la page affiche les nombres de produits sous la vue "Grid"
    SeleniumLibrary.Click Element  locator=//button[@id="grid-view"]
    ${grid_product}  SeleniumLibrary.Get Text  locator=//div[text()='Showing 1 to 4 of 4 (1 Pages)']
    Set Global Variable  ${text_in_grid_product}   ${grid_product}

il modifie la vue d'affichage des produits affichés pour la vue "List"
    SeleniumLibrary.Click Element  locator=//button[@id="list-view"]
    ${view_product}  SeleniumLibrary.Get Text  locator=//div[text()='Showing 1 to 4 of 4 (1 Pages)']  
    Set Global Variable  ${text_in_view_product}   ${view_product}


les mêmes produits sont affichés
    BuiltIn.Should Be Equal  first=${text_in_grid_product}  second=${text_in_view_product} 
    Sleep  3s  


 
