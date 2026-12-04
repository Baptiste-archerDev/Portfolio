@echo off
chcp 65001 >nul
title Publication Portfolio vers GitHub - Baptiste Laffond
color 0F

set "DEPOT=https://github.com/Baptiste-archerDev/Portfolio.git"

echo ==============================================================================
echo    PORTFOLIO BAPTISTE LAFFOND - REMPLACEMENT COMPLET SUR GITHUB
echo ==============================================================================
echo.
echo  ATTENTION : tout le contenu actuel du depot GitHub va etre SUPPRIME
echo  et remplace par le contenu de ce dossier (historique compris).
echo.
pause
echo.

REM --- Se placer dans le dossier du portfolio --------------------------------
REM Le script doit etre DANS le dossier portfolio (a cote de index.html).
REM S'il est place dans le dossier parent, il entre automatiquement dans "portfolio".
cd /d "%~dp0"
if not exist "index.html" (
    if exist "portfolio\index.html" (
        cd /d "%~dp0portfolio"
    ) else (
        echo  ERREUR : aucun fichier index.html trouve ici.
        echo  Placez ce script dans le dossier du portfolio, a cote de index.html.
        echo.
        pause
        exit /b 1
    )
)
echo  Dossier publie : %CD%
echo.

REM --- 1. Repartir de zero en local ------------------------------------------
echo [1/4] Suppression de l'ancien historique local...
if exist ".git" rmdir /s /q ".git"
git init >nul
git branch -M main >nul 2>&1
echo     Nouveau depot local cree.
echo.

REM Identite Git (seulement si elle n'est pas deja configuree sur le PC)
git config user.email >nul 2>&1
if errorlevel 1 git config user.email "baptiste-archerdev@users.noreply.github.com"
git config user.name >nul 2>&1
if errorlevel 1 git config user.name "Baptiste Laffond"

REM --- 2. Ajouter les fichiers -----------------------------------------------
echo [2/4] Indexation des fichiers du portfolio...
git add -A
git commit -m "Portfolio Baptiste Laffond - version complete" >nul
if errorlevel 1 (
    echo     ERREUR : aucun fichier a envoyer.
    pause
    exit /b 1
)
echo     Fichiers prets (a la racine du depot).
echo.

REM --- 3. Lier au depot GitHub ------------------------------------------------
echo [3/4] Configuration du depot GitHub cible...
git remote add origin %DEPOT%
echo     Depot : %DEPOT%
echo.

REM --- 4. Envoi force : ecrase tout ce qui existe sur GitHub ------------------
echo [4/4] Envoi vers GitHub (remplacement complet)...
echo     Si une fenetre de navigateur s'ouvre, cliquez sur "Authorize" ou "Sign in".
echo.
git push -u origin main --force
if errorlevel 1 goto echec

echo.
echo ==============================================================================
echo    SUCCES ! L'ancienne version a ete remplacee par la nouvelle.
echo ==============================================================================
echo.
echo Votre depot : https://github.com/Baptiste-archerDev/Portfolio
echo.
echo GitHub Pages (a faire une seule fois si ce n'est pas deja active) :
echo   1. Allez sur https://github.com/Baptiste-archerDev/Portfolio/settings/pages
echo   2. Source : branche 'main', dossier '/ root', puis 'Save'
echo.
echo Votre site : https://baptiste-archerdev.github.io/Portfolio/
echo (la mise a jour peut prendre 1 a 2 minutes)
echo.
pause
exit /b 0

:echec
echo.
echo ==============================================================================
echo    ATTENTION : l'envoi n'a pas pu aboutir.
echo ==============================================================================
echo.
echo Verifications :
echo   1. Le depot https://github.com/Baptiste-archerDev/Portfolio doit exister.
echo   2. Si GitHub demande une autorisation dans le navigateur, cliquez 'Authorize'.
echo   3. Un fichier de plus de 100 Mo bloque l'envoi : ajoutez-le au .gitignore.
echo.
pause
exit /b 1
