// Example parameters for deploying the log-analytics-workspace module.
// Deploy with: az deployment group create -g <rg> --template-file log-analytics-workspace.bicep --parameters @log-analytics-workspace.bicepparam
using '../modules/log-analytics-workspace.bicep'

param name = 'log-myworkspace-dev'
param location = 'eastus'
param retentionInDays = 90
param skuName = 'PerGB2018'
param tags = {
  Environment: 'dev'
  ManagedBy: 'Bicep'
}
