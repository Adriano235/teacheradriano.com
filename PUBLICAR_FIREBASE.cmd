@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1
if not exist "public\index.html" goto :extract
if not exist "firebase.json" goto :extract
where npx.cmd >nul 2>&1 || goto :node
set "CLI=npx.cmd --yes firebase-tools@16.0.1"
call %CLI% login
if errorlevel 1 goto :err
call %CLI% projects:list
if errorlevel 1 goto :err
echo.
echo O envio atualiza o site padrao do projeto escolhido.
echo As apostilas, os slides e os gabaritos ficam publicos.
set "PROJECT="
set /p "PROJECT=Digite o ID do projeto para publicar ou pressione Enter para sair: "
if not defined PROJECT goto :end
powershell.exe -NoProfile -Command "if ($env:PROJECT -cnotmatch '^[a-z][a-z0-9-]{4,28}[a-z0-9]$') {exit 1}"
if errorlevel 1 goto :err
call %CLI% deploy --only hosting --project "%PROJECT%"
if errorlevel 1 goto :err
echo Publicacao concluida. Veja a Hosting URL acima.
goto :end
:node
echo Instale o Node.js LTS em https://nodejs.org/ e abra este arquivo novamente.
goto :end
:extract
echo Extraia o ZIP inteiro antes de abrir este arquivo.
goto :end
:err
echo Publicacao nao confirmada. Confira o ID, o login e as mensagens acima.
:end
popd
pause
