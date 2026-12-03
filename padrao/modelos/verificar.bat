@echo off
REM Verificação sem IA: roda no PC ou no notebook corporativo.
REM Requer o uv instalado (https://docs.astral.sh/uv/).
cd /d "%~dp0"
echo === Montando o ambiente (uv sync) ===
uv sync || goto erro
echo === Rodando os testes ===
uv run pytest -q || goto erro
echo.
echo OK: tudo passou.
pause
exit /b 0
:erro
echo.
echo FALHOU: veja a mensagem acima.
pause
exit /b 1
