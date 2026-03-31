# Bicep Module Library with Automated Testing

[![Bicep](https://img.shields.io/badge/Bicep-Module%20Library-blue?logo=microsoft-azure)](.)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![GitHub Actions](https://img.shields.io/badge/CI-Validation-green?logo=github-actions)](.)

A reusable Bicep module library for Azure monitoring foundations, packaged with validation scripts, an example deployment, and CI-ready checks that demonstrate real infrastructure-as-code maturity instead of one-off templates.

## What This Project Demonstrates

- Reusable module authoring with clear inputs and outputs
- Example composition that proves the modules work together
- Parameter-file driven validation with Bicep best practices
- CI automation that compiles modules and optionally runs `what-if`

## Modules Included

| Module | Purpose | Outputs |
|--------|---------|---------|
| `log-analytics-workspace.bicep` | Deploys a Log Analytics workspace | Workspace ID, customer ID |
| `action-group.bicep` | Creates an Azure Monitor action group | Action group ID |
| `metric-alert.bicep` | Deploys a reusable static-threshold metric alert | Metric alert ID |

## Quick Start

### Validate the Modules

```powershell
pwsh ./tests/validate-modules.ps1
```

### Optional `what-if`

Set `AZURE_RESOURCE_GROUP` in your shell before running the validation script to trigger an Azure `what-if` against the example deployment.

```powershell
$env:AZURE_RESOURCE_GROUP = 'rg-bicep-modules'
pwsh ./tests/validate-modules.ps1
```

## Example Composition

The example deployment builds a small monitoring stack:

- Storage account to act as a monitored target
- Log Analytics workspace for operational telemetry
- Action group for email notifications
- Metric alert wired to the storage account

## Project Structure

```
├── .github/
│   └── workflows/
│       └── validate.yml                   # CI validation workflow
├── examples/
│   └── monitoring-stack/
│       └── main.bicep                     # End-to-end example using the modules
├── modules/
│   ├── action-group.bicep                 # Azure Monitor action group module
│   ├── log-analytics-workspace.bicep      # Log Analytics workspace module
│   └── metric-alert.bicep                 # Metric alert module
├── tests/
│   ├── monitoring-stack.bicepparam        # Parameter file for example validation
│   └── validate-modules.ps1               # Build and optional what-if validation
├── bicepconfig.json                       # Analyzer configuration
├── .gitignore
├── LICENSE
└── README.md
```

## Publishing

```bash
git clone https://github.com/RyanKelleyCosing/bicep-module-library.git
```

## License

MIT License - see [LICENSE](LICENSE) for details.