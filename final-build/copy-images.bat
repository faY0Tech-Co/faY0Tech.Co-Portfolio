@echo off
REM FaY0Tech Portfolio - Image Consolidation Script
REM Copies deduplicated images from source to final-build folder
REM Run this from the portfolio root directory

setlocal enabledelayedexpansion

set "SOURCE=portfolio website sample images"
set "PROJECTS=final-build\public\images\projects"
set "BRANDING=final-build\public\images\branding"

echo.
echo ======================================================
echo FaY0Tech Portfolio - Consolidating Images
echo ======================================================
echo.

REM Create directories if they don't exist
if not exist "%PROJECTS%" mkdir "%PROJECTS%"
if not exist "%BRANDING%" mkdir "%BRANDING%"

REM Copy project images
echo Copying project images...
echo.

copy "%SOURCE%\Kofoshi Nigerian Kitchen, Houston 1.PNG" "%PROJECTS%\kofoshi-nigerian-kitchen.jpg" >nul && echo [OK] Kofoshi Nigerian Kitchen
copy "%SOURCE%\Swan Towers Hotel, Bahrain 1.PNG" "%PROJECTS%\swan-towers-hotel.jpg" >nul && echo [OK] Swan Towers Hotel
copy "%SOURCE%\Tamberman Restaurant, Abeokuta.PNG" "%PROJECTS%\tamberman-restaurant.jpg" >nul && echo [OK] Tamberman Restaurant
copy "%SOURCE%\Jevenom Hotel, Ibafo, Ogun.PNG" "%PROJECTS%\jevenom-hotel.jpg" >nul && echo [OK] Jevenom Hotel
copy "%SOURCE%\The Bams Unisex Salon, Mowe, Ogun.PNG" "%PROJECTS%\the-bams-salon.jpg" >nul && echo [OK] The Bams Salon
copy "%SOURCE%\Hugs & Mugs Cafe Abuja.PNG" "%PROJECTS%\hugs-mugs-cafe.jpg" >nul && echo [OK] Hugs & Mugs Cafe
copy "%SOURCE%\Rehome Brisbane, Australia.PNG" "%PROJECTS%\rehome-brisbane.jpg" >nul && echo [OK] Rehome Brisbane
copy "%SOURCE%\Command Day Secondary School, OSHODI, LAGOS.PNG" "%PROJECTS%\command-day-school.jpg" >nul && echo [OK] Command Day School
copy "%SOURCE%\SkayWay Logistics, Abeokuta.PNG" "%PROJECTS%\skayway-logistics.jpg" >nul && echo [OK] SkayWay Logistics
copy "%SOURCE%\SipNdrink Cocktails, ikeja.PNG" "%PROJECTS%\sipndrink-cocktails.jpg" >nul && echo [OK] SipNdrink Cocktails
copy "%SOURCE%\Vicaries Royal Hotel, Ogun.PNG" "%PROJECTS%\vicaries-royal-hotel.jpg" >nul && echo [OK] Vicaries Royal Hotel

echo.
echo Copying branding images...
echo.

copy "%SOURCE%\LOGO 3.jpeg" "%BRANDING%\logo.jpg" >nul && echo [OK] Logo
copy "%SOURCE%\profile pic (1).jpeg" "%BRANDING%\profile.jpg" >nul && echo [OK] Profile Picture

echo.
echo ======================================================
echo Image consolidation complete!
echo ======================================================
echo.

REM Count files
for /f %%A in ('dir /b /a-d "%PROJECTS%" 2^>nul ^| find /c /v ""') do set projects_count=%%A
for /f %%B in ('dir /b /a-d "%BRANDING%" 2^>nul ^| find /c /v ""') do set branding_count=%%B

echo Project images: %projects_count%
echo Branding images: %branding_count%
echo.
echo Total images consolidated: %projects_count% + %branding_count% = success!
echo.
pause
