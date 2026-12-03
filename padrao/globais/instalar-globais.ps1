# Copia as instruções globais para as três IAs (Claude Code, Codex, Gemini).
# Rode no PowerShell, de dentro de C:\Dev\Claude-Skills:  .\padrao\globais\instalar-globais.ps1
# Se o arquivo de destino já existir, ele é guardado com a extensão .bak antes.

$origem = Join-Path $PSScriptRoot "INSTRUCOES-GLOBAIS.md"
$destinos = @(
    (Join-Path $env:USERPROFILE ".claude\CLAUDE.md"),
    (Join-Path $env:USERPROFILE ".codex\AGENTS.md"),
    (Join-Path $env:USERPROFILE ".gemini\GEMINI.md")
)

foreach ($destino in $destinos) {
    $pasta = Split-Path $destino
    if (-not (Test-Path $pasta)) { New-Item -ItemType Directory -Path $pasta | Out-Null }
    if (Test-Path $destino) {
        Copy-Item $destino "$destino.bak" -Force
        Write-Host "Backup criado: $destino.bak" -ForegroundColor Yellow
    }
    Copy-Item $origem $destino -Force
    Write-Host "OK: $destino" -ForegroundColor Green
}
Write-Host "Pronto. Feche e abra as IAs para elas lerem as instruções novas."
