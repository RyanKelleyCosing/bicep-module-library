@description('Name of the metric alert.')
param name string

@description('Azure location for the metric alert. Use global for most monitor resources.')
param location string = 'global'

@description('Target resource ID monitored by the alert.')
param targetResourceId string

@description('Target resource type for the alert.')
param targetResourceType string

@description('Target resource region for the alert.')
param targetResourceRegion string

@description('Metric namespace evaluated by the alert.')
param metricNamespace string

@description('Metric name evaluated by the alert.')
param metricName string

@description('Name assigned to the alert criterion.')
param criterionName string = 'thresholdCheck'

@description('Comparison operator for the threshold check.')
@allowed([
  'Equals'
  'GreaterThan'
  'GreaterThanOrEqual'
  'LessThan'
  'LessThanOrEqual'
])
param operator string = 'GreaterThan'

@description('Aggregation applied over the metric window.')
@allowed([
  'Average'
  'Count'
  'Maximum'
  'Minimum'
  'Total'
])
param timeAggregation string = 'Average'

@description('Numeric threshold that triggers the alert.')
param threshold int

@description('How often the alert is evaluated.')
param evaluationFrequency string = 'PT5M'

@description('Window size used for evaluation.')
param windowSize string = 'PT15M'

@description('Alert severity from 0 to 4.')
@minValue(0)
@maxValue(4)
param severity int = 2

@description('Optional action group resource ID. Leave blank to deploy the alert without an action group.')
param actionGroupId string = ''

@description('Whether the alert is enabled.')
param enabled bool = true

@description('Whether Azure Monitor should auto-resolve the alert when the signal recovers.')
param autoMitigate bool = true

@description('Friendly description included with the alert.')
param alertDescription string = 'Metric alert deployed from the reusable Bicep module library.'

@description('Tags applied to the metric alert.')
param tags object = {}

resource metricAlert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: name
  location: location
  tags: tags
  properties: {
    actions: !empty(actionGroupId) ? [
      {
        actionGroupId: actionGroupId
      }
    ] : []
    autoMitigate: autoMitigate
    criteria: {
      'odata.type': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'
      allOf: [
        {
          criterionType: 'StaticThresholdCriterion'
          metricName: metricName
          metricNamespace: metricNamespace
          name: criterionName
          operator: operator
          skipMetricValidation: true
          threshold: threshold
          timeAggregation: timeAggregation
        }
      ]
    }
    description: alertDescription
    enabled: enabled
    evaluationFrequency: evaluationFrequency
    scopes: [
      targetResourceId
    ]
    severity: severity
    targetResourceRegion: targetResourceRegion
    targetResourceType: targetResourceType
    windowSize: windowSize
  }
}

output metricAlertId string = metricAlert.id
