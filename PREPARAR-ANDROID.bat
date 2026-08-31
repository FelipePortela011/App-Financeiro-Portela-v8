@echo off
title Meu Financeiro - Preparar Android
echo ==========================================
echo   MEU FINANCEIRO - PORTELA / ANDROID
echo ==========================================
echo.
where node >nul 2>nul
if %errorlevel% neq 0 (
  echo [ERRO] Node.js nao encontrado.
  echo Instale o Node.js LTS e execute este arquivo novamente.
  pause
  exit /b
)

echo [1/4] Instalando dependencias...
call npm install
if %errorlevel% neq 0 goto erro

if not exist android (
  echo [2/4] Criando projeto Android...
  call npx cap add android
  if %errorlevel% neq 0 goto erro
) else (
  echo [2/4] Projeto Android ja existe.
)

echo [3/4] Sincronizando aplicativo...
call npx cap sync android
if %errorlevel% neq 0 goto erro

echo [4/4] Abrindo Android Studio...
call npx cap open android
if %errorlevel% neq 0 goto erro

echo.
echo Projeto aberto. No Android Studio use:
echo Build ^> Build App Bundle(s) / APK(s) ^> Build APK(s)
echo.
pause
exit /b

:erro
echo.
echo Ocorreu um erro durante a preparacao.
echo Confira se Node.js, npm e Android Studio estao instalados.
pause
