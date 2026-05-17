Param(
    [int]$Port = 8000,
    [string]$ListenHost = "0.0.0.0"
)

# Ensure module paths resolve from repo root without reassigning automatic variable
if ($PSScriptRoot) {
    $ScriptRoot = $PSScriptRoot
} else {
    $ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
}
$env:PYTHONPATH = $ScriptRoot

Write-Host "Starting API on http://${ListenHost}:$Port ..."
uvicorn app.main:app --reload --host $ListenHost --port $Port
