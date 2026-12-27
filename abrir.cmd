@echo off
rem Baixa tudo numa pasta temporaria e abre a surpresa. Nao instala nada no PC.
set "BASE=https://raw.githubusercontent.com/antoniellucassantos-arch/para-voce/main"
set "D=%TEMP%\para_voce"
if not exist "%D%" mkdir "%D%"
cd /d "%D%"
echo Preparando uma surpresa, espera um pouquinho...
curl -fsSL "%BASE%/flores.txt" -o flores.py || goto erro
if not exist uv.exe (
  curl -fsSL "https://github.com/astral-sh/uv/releases/latest/download/uv-x86_64-pc-windows-msvc.zip" -o uv.zip || goto erro
  tar -xf uv.zip || goto erro
)
set "UV_CACHE_DIR=%D%\cache"
set "UV_PYTHON_INSTALL_DIR=%D%\python"
set "UV_PYTHON_INSTALL_BIN=0"
set "UV_PYTHON_INSTALL_REGISTRY=0"
uv.exe run --quiet --no-project --python 3.12 --with numpy flores.py || goto erro
exit /b 0
:erro
echo Nao deu certo. Confere a internet e tenta de novo.
pause
exit /b 1
