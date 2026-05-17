Param(
    [string]$Data = "data/sample.csv",
    [string]$OutDir = "models"
)

# Determine script root without assigning to automatic variable
if ($PSScriptRoot) {
    $ScriptRoot = $PSScriptRoot
} else {
    $ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
}
$env:PYTHONPATH = $ScriptRoot

Write-Host "Training model with data '$Data' -> '$OutDir' ..."
python -m ml.train --data $Data --out_dir $OutDir
