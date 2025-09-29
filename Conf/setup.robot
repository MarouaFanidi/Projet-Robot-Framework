*** Keywords ***

Ouvrir navigateur
    SeleniumLibrary.Open Browser  url=https://tutorialsninja.com/demo/index.php?route=common/home  browser=Chrome
    SeleniumLibrary.Maximize Browser Window 

Fermer navigateur et capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image.png
    SeleniumLibrary.Close Browser 