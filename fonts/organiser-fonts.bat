@echo off
chcp 65001 >nul
if not exist "structure.tex" (
  echo ERREUR: placez ce script dans le dossier template-latex, puis relancez-le.
  pause
  exit /b 1
)
mkdir "fonts\Lora" 2>nul
mkdir "fonts\StardosStencil" 2>nul
mkdir "fonts\NewCMMath" 2>nul
move /Y "Lora-Regular.ttf" "fonts\Lora\" >nul
move /Y "Lora-Bold.ttf" "fonts\Lora\" >nul
move /Y "Lora-Italic.ttf" "fonts\Lora\" >nul
move /Y "Lora-BoldItalic.ttf" "fonts\Lora\" >nul
move /Y "OFL-Lora.txt" "fonts\Lora\OFL.txt" >nul
move /Y "StardosStencil-Regular.ttf" "fonts\StardosStencil\" >nul
move /Y "StardosStencil-Bold.ttf" "fonts\StardosStencil\" >nul
move /Y "OFL-StardosStencil.txt" "fonts\StardosStencil\OFL.txt" >nul
move /Y "NewCMMath-Bold.otf" "fonts\NewCMMath\" >nul
move /Y "License.txt" "fonts\NewCMMath\License.txt" >nul
if exist "Lora\" ren "Lora" "Lora-ancien"
echo.
echo Termine. Verifiez le dossier fonts, puis compilez avec XeLaTeX.
pause
