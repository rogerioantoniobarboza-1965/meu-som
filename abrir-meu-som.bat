@echo off
chcp 65001 >nul
title Meu Som

rem ============================================================
rem  COMO USAR:
rem  1. Deixe este arquivo na MESMA pasta do meu-som.html
rem     (ex.: D:\_ Claude\Meu Site\)
rem  2. De um duplo-clique aqui.
rem  3. Vai abrir o site no navegador ja pelo endereco certo
rem     (http://localhost:8000), e os videos do YouTube tocam.
rem  4. Uma janelinha preta do servidor fica aberta enquanto
rem     voce usa o site. Quando terminar, e so fechar ela.
rem ============================================================

cd /d "%~dp0"

rem escolhe qual pagina abrir (prefere meu-som.html)
set "PAGE="
if exist "meu-som.html" set "PAGE=meu-som.html"
if not defined PAGE for %%f in (*.html) do if not defined PAGE set "PAGE=%%f"

rem sobe o servidor numa janela propria (tenta python, depois py)
start "Meu Som - servidor (feche para parar)" cmd /k "python -m http.server 8000 || py -m http.server 8000 || echo. & echo [!] Python nao encontrado. Instale em https://python.org e marque ADD TO PATH. & pause"

rem espera 1 segundo e abre o navegador
timeout /t 1 >nul
if defined PAGE (
  start "" "http://localhost:8000/%PAGE%"
) else (
  start "" "http://localhost:8000/"
)

exit
