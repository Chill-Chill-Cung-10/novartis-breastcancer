param(
    [Parameter(Mandatory)]
    [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_-]*$')]
    [string]$KaggleUser,

    [ValidateSet('Prepare', 'Run', 'Status', 'Output')]
    [string]$Action = 'Prepare'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$kernel = "$KaggleUser/novartis-breast-cancer-t4-check"
$runDir = Join-Path $root 'runs/t4-check'
$artifactDir = Join-Path $root 'artifacts/t4-check'

if ($Action -in 'Prepare', 'Run') {
    New-Item -ItemType Directory -Path $runDir -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $root 'kaggle/check_t4.py') -Destination $runDir
    $metadata = @{
        id = $kernel
        title = 'Novartis Breast Cancer T4 Check'
        code_file = 'check_t4.py'
        language = 'python'
        kernel_type = 'script'
        is_private = $true
        enable_gpu = $true
        enable_internet = $false
        dataset_sources = @()
        competition_sources = @()
        kernel_sources = @()
    }
    $metadataFile = Join-Path $runDir 'kernel-metadata.json'
    [System.IO.File]::WriteAllText($metadataFile, ($metadata | ConvertTo-Json))
}

switch ($Action) {
    Prepare { Write-Output $runDir }
    Run { uvx --with six 'kaggle==2.2.5' kernels push -p $runDir --accelerator NvidiaTeslaT4 --timeout 600 }
    Status { uvx --with six 'kaggle==2.2.5' kernels status $kernel }
    Output { uvx --with six 'kaggle==2.2.5' kernels output $kernel -p $artifactDir }
}

if ($Action -ne 'Prepare' -and $LASTEXITCODE -ne 0) {
    throw "Kaggle CLI exited with code $LASTEXITCODE during $Action."
}
