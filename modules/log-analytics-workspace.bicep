@description('Name of the Log Analytics workspace.')
param name string

@description('Azure region for the workspace.')
param location string

@description('Retention in days for workspace data.')
@minValue(30)
@maxValue(730)
param retentionInDays int = 30

@description('SKU name for the workspace.')
param skuName string = 'PerGB2018'

@description('Tags applied to the workspace.')
param tags object = {}

resource workspace 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: name
  location: location
  tags: tags
  properties: {
    retentionInDays: retentionInDays
    sku: {
      name: skuName
    }
  }
}

output workspaceId string = workspace.id
output customerId string = workspace.properties.customerId
