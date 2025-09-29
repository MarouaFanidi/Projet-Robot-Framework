*** Settings ***
library  SeleniumLibrary
Library  String
Resource  ../Conf/setup.robot 
Resource  ../Pages/Login.robot 
Test Setup  Ouvrir navigateur
Test Teardown  Fermer navigateur et capture ecran

*** Variables *** 
${firstname}   john
${lastname}   Smith
${tel}   060102030405 
${password}   pass@123
${confirmPassword}   pass@123

${Xpath.button_login}   //input[@type="submit"]




*** Test Cases ***

 
 	
Inscription d'un Nouveau Compte  #cas 1
    [Documentation]  ce cas de test verifie l'inscription d'utilisateur    
    [Tags]  RBF001  
    GIVEN L'utilisateur est sur la page d'inscription

    AND Generer Email Aleatoire    #

    WHEN il remplit tous les champs du formulaire

    AND il clique sur le bouton "continuer"
    
    THEN le compte de l'utilisateur est créé avec succès 

Se connecter avec des identifiants valide   #cas 2
    [Documentation]  ce cas de test verifie l'authentification d'utilisateur
    [Tags]  RBF002
    GIVEN L'utilisateur est sur la page de login

    WHEN il entre un email et un password valide

    AND clique sur le bouton "Login"
    
    THEN l'utilisateur est bien connecté 

Se connecter avec des identifiants invalide   #cas 3
    [Documentation]  ce cas de test verifie si les informations invalide
    [Tags]  RBF003
    GIVEN L'utilisateur est sur la page de connexion

    WHEN il entre un email et un password invalide

    AND clique sur le bouton "Login" de connexion

    THEN un message d'erreur "Warning: No match" s'affiche

    AND l'utilisateur n'est pas connecté


*** Keywords *** 

Generer Email Aleatoire    
    ${random}    Generate Random String    6    [LETTERS]   #utilisation de keyword Generate Random String
    ${newEmail}    Set Variable    ${random}@yopmail.com
    Set Suite Variable    ${email}    ${newEmail}

L'utilisateur est sur la page d'inscription
    SeleniumLibrary.Click Element  locator=//a[@title="My Account"]
    Sleep  3s  
    SeleniumLibrary.Click Element  locator=//a[text()="Register"]
    Sleep  3s
    SeleniumLibrary.Page Should Contain Element  locator=//div[@id="content"]/child::h1

il remplit tous les champs du formulaire
    SeleniumLibrary.Input Text  locator=//input[@id="input-firstname"]  text=${firstname}
    SeleniumLibrary.Input Text  locator=//input[@id="input-lastname"]  text=${lastname}
    SeleniumLibrary.Input Text  locator=//input[@id="input-email"]  text=${email}
    SeleniumLibrary.Input Text  locator=//input[@id="input-telephone"]  text=${tel} 
    SeleniumLibrary.Input Text  locator=//input[@id="input-password"]  text=${password} 
    SeleniumLibrary.Input Text  locator=//input[@id="input-confirm"]  text=${confirmPassword}  
    SeleniumLibrary.Click Element  locator=//label[text()='Yes']
    SeleniumLibrary.Click Element  locator=//input[@type="checkbox"]
    Sleep  3s

il clique sur le bouton "continuer"
    SeleniumLibrary.Click Element  locator=${Xpath.button_login}

le compte de l'utilisateur est créé avec succès
    SeleniumLibrary.Page Should Contain Element  locator=//h1[text()="Your Account Has Been Created!"]
    Sleep  3s


L'utilisateur est sur la page de login
    SeleniumLibrary.Click Element  locator=//a[@title="My Account"]
    Sleep  3s  
    SeleniumLibrary.Click Element  locator=//a[text()="Login"]
    Sleep  3s
    SeleniumLibrary.Page Should Contain Element  locator=${Xpath.button_login}

il entre un email et un password valide
    SeleniumLibrary.Input Text  locator=//input[@id="input-email"]  text=${email}
    SeleniumLibrary.Input Text  locator=//input[@id="input-password"]  text=${password} 
    Sleep   3s

clique sur le bouton "Login"
    SeleniumLibrary.Click Element  locator=${Xpath.button_login}


l'utilisateur est bien connecté 
    SeleniumLibrary.Page Should Contain Element  locator=//h2[text()="My Account"]
    Sleep  3s

L'utilisateur est sur la page de connexion
    login

il entre un email et un password invalide
    invalideEmailPassword  email_ivalide=testemail2@yopmail.com  password_invalide=incorrectpassword

clique sur le bouton "Login" de connexion
    SeleniumLibrary.Click Element  locator=${Xpath.button_login}

un message d'erreur "Warning: No match" s'affiche
    SeleniumLibrary.Page Should Contain Element  locator=//div[contains(text(), 'No match')]

l'utilisateur n'est pas connecté
    SeleniumLibrary.Page Should Contain Element  locator=${Xpath.button_login}
    Sleep   3s 