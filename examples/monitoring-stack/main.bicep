@description('Environment name used for naming and tagging.')
@allowed([
  'dev'
  'prod'
])
param environment string = 'dev'

@description('Azure region for the example deployment.')
param location string = resourceGroup().location

@description('Email address used by the action group.')
param alertEmail string = 'alerts@example.com'

var shortEnvironment = environment == 'prod' ? 'prod' : 'dev'
var suffix = substring(uniqueString(resourceGroup().id), 0, 8)
var storageAccountName = 'stmod${shortEnvironment}${suffix}'
var tags = {
  Environment: environment
  ManagedBy: 'Bicep'
  Project: 'Bicep-Module-Library'
}

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
  tags: tags
}

module workspace '../../modules/log-analytics-workspace.bicep' = {
  name: 'workspaceModule'
  params: {
    location: location
    name: 'log-modules-${shortEnvironment}-${suffix}'
    retentionInDays: 30
    tags: tags
  }
}

module actionGroup '../../modules/action-group.bicep' = {
  name: 'actionGroupModule'
  params: {
    emailReceivers: [
      {
        emailAddress: alertEmail
        name: 'platformOnCall'
        useCommonAlertSchema: true
      }
    ]
    name: 'ag-modules-${shortEnvironment}-${suffix}'
    shortName: shortEnvironment == 'prod' ? 'MONPROD' : 'MONDEV'
    tags: tags
  }
}

module metricAlert '../../modules/metric-alert.bicep' = {
  name: 'metricAlertModule'
  params: {
    actionGroupId: actionGroup.outputs.actionGroupId
    alertDescription: 'Alert when the example storage account starts consuming capacity.'
    metricName: 'UsedCapacity'
    metricNamespace: 'Microsoft.Storage/storageAccounts'
    name: 'storage-capacity-${shortEnvironment}-${suffix}'
    targetResourceId: storageAccount.id
    targetResourceRegion: location
    targetResourceType: 'Microsoft.Storage/storageAccounts'
    threshold: 1
    timeAggregation: 'Average'
    tags: tags
  }
}

output storageAccountId string = storageAccount.id
output workspaceId string = workspace.outputs.workspaceId
output actionGroupId string = actionGroup.outputs.actionGroupId
output metricAlertId string = metricAlert.outputs.metricAlertId
