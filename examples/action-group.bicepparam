// Example parameters for deploying the action-group module.
// Deploy with: az deployment group create -g <rg> --template-file action-group.bicep --parameters @action-group.bicepparam
using '../modules/action-group.bicep'

param name = 'ag-ops-alerts'
param shortName = 'OpsAlerts'
param location = 'global'
param enabled = true
param emailReceivers = [
  {
    name: 'on-call-engineer'
    emailAddress: 'oncall@example.com'
    useCommonAlertSchema: true
  }
]
param tags = {
  Environment: 'prod'
  ManagedBy: 'Bicep'
}
