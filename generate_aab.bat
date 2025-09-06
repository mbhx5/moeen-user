@echo off
echo ========================================
echo Generation de l''AAB avec signature
echo ========================================
echo.

echo 1. Verification du keystore...
if exist "android\app\upload-keystore.jks" (
    echo [OK] Keystore trouve
) else (
    echo [ERREUR] Keystore manquant
    pause
    exit /b 1
)

echo.
echo 2. Verification du build.gradle...
if exist "android\app\build.gradle" (
    echo [OK] build.gradle trouve
) else (
    echo [ERREUR] build.gradle manquant
    pause
    exit /b 1
)

echo.
echo 3. Generation de l''AAB...
flutter build appbundle --release

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [SUCCES] AAB genere avec succes!
    echo.
    echo L''AAB se trouve dans: build\app\outputs\bundle\release\
    echo.
    dir "build\app\outputs\bundle\release\*.aab"
) else (
    echo.
    echo [ERREUR] Echec de la generation de l''AAB
    echo.
    echo Tentative avec Gradle direct...
    cd android
    call gradlew bundleRelease
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo [SUCCES] AAB genere avec Gradle!
        echo.
        echo L''AAB se trouve dans: app\build\outputs\bundle\release\
        echo.
        dir "app\build\outputs\bundle\release\*.aab"
    ) else (
        echo.
        echo [ERREUR] Echec avec Gradle aussi
    )
)

echo.
pause
