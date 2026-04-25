// Example parameters for deploying the metric-alert module.
// Deploy with: az deployment group create -g <rg> --template-file metric-alert.bicep --parameters @metric-alert.bicepparam
using '../modules/metric-alert.bicep'

param name = 'alert-cpu-high-vm-example'
param location = 'global'
param targetResourceId = '/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-example/providers/Microsoft.Compute/virtualMachines/vm-example'
param targetResourceType = 'Microsoft.Compute/virtualMachines'
param targetResourceRegion = 'eastus'
param metricNamespace = 'Microsoft.Compute/virtualMachines'
param metricName = 'Percentage CPU'
param criterionName = 'HighCpuThreshold'
param operator = 'GreaterThan'
param timeAggregation = 'Average'
param threshold = 85
param evaluationFrequency = 'PT5M'
