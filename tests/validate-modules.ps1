$ErrorActionPreference = 'Stop'

function Initialize-BicepTool {
    $script:BicepMode = 'bicep'
    $script:BicepExecutable = $null

    $bicepCommand = Get-Command bicep -ErrorAction SilentlyContinue
    if ($bicepCommand) {
        $script:BicepExecutable = $bicepCommand.Source
        return
    }

    $azCommand = Get-Command az -ErrorAction SilentlyContinue
    if (-not $azCommand) {
        throw 'Install either the Bicep CLI or Azure CLI before running validation.'
    }

    $script:BicepMode = 'az'
    az bicep install | Out-Null
}

function Invoke-BicepBuild {
    param(
        [Parameter(Mandatory = $true)]
        [string]$FilePath
    )

    if ($script:BicepMode -eq 'bicep') {
        & $script:BicepExecutable build --file $FilePath | Out-Null
        return
    }

    az bicep build --file $FilePath | Out-Null
}

function Invoke-BicepBuildParams {
    param(
        [Parameter(Mandatory = $true)]
        [string]$FilePath
    )

    if ($script:BicepMode -eq 'bicep') {
        & $script:BicepExecutable build-params --file $FilePath | Out-Null
        return
    }

    az bicep build-params --file $FilePath | Out-Null
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$bicepFiles = @(
    'modules/log-analytics-workspace.bicep'
    'modules/action-group.bicep'
    'modules/metric-alert.bicep'
    'examples/monitoring-stack/main.bicep'
)

$bicepParamFiles = @(
    'tests/monitoring-stack.bicepparam'
    'examples/action-group.bicepparam'
    'examples/log-analytics-workspace.bicepparam'
    'examples/metric-alert.bicepparam'
)

Push-Location $repoRoot
try {
    Initialize-BicepTool

    foreach ($file in $bicepFiles) {
        Invoke-BicepBuild -FilePath $file
        Write-Host "Validated $file"
    }

    foreach ($paramFile in $bicepParamFiles) {
        Invoke-BicepBuildParams -FilePath $paramFile
        Write-Host "Validated $paramFile"
    }

    $azCommand = Get-Command az -ErrorAction SilentlyContinue
    if ($azCommand -and $env:AZURE_RESOURCE_GROUP) {
        az deployment group what-if `
            --resource-group $env:AZURE_RESOURCE_GROUP `
            --template-file examples/monitoring-stack/main.bicep `
            --parameters tests/monitoring-stack.bicepparam | Out-Null

        Write-Host 'Executed Azure what-if validation.'
    }
    else {
        Write-Host 'Skipping Azure what-if. Set AZURE_RESOURCE_GROUP to enable it.'
    }
}
finally {
    Pop-Location
}