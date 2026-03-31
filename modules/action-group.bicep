type EmailReceiver = {
  emailAddress: string
  name: string
  useCommonAlertSchema: bool
}

@description('Name of the Azure Monitor action group.')
param name string

@description('Short name shown in notifications. Maximum 12 characters.')
@maxLength(12)
param shortName string

@description('Azure location for the action group resource.')
param location string = 'global'

@description('Whether the action group is enabled.')
param enabled bool = true

@description('Email receivers attached to the action group.')
param emailReceivers EmailReceiver[] = []

@description('Tags applied to the action group.')
param tags object = {}

resource actionGroup 'Microsoft.Insights/actionGroups@2023-01-01' = {
  name: name
  location: location
  tags: tags
  properties: {
    emailReceivers: emailReceivers
    enabled: enabled
    groupShortName: shortName
  }
}

output actionGroupId string = actionGroup.id
