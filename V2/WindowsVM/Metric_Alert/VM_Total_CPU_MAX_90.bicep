param targetResourceRegion string
param location string = 'global'
param actionGroupId string = ''
param alertScopeId string = resourceGroup().id

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[WindowsVM]VM_Total_CPU_MAX_90'
  location: location
  properties: {
    description: 'Percentage CPU >= 90 (CRITICAL)'
    severity: 1
    enabled: true
    scopes: [ alertScopeId ]
    targetResourceType: 'Microsoft.Compute/virtualMachines'
    targetResourceRegion: targetResourceRegion
    evaluationFrequency: 'PT5M'
    windowSize: 'PT5M'
    criteria: {
      'odata.type': 'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria'
      allOf: [
        {
          name: 'Metric1'
          criterionType: 'StaticThresholdCriterion'
          skipMetricValidation: true
          metricNamespace: 'Microsoft.Compute/virtualMachines'
          metricName: 'Percentage CPU'
          operator: 'GreaterThanOrEqual'
          threshold: 90
          timeAggregation: 'Maximum'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}


