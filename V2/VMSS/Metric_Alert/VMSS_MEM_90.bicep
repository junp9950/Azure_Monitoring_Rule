param targetResourceRegion string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[VMSS]VMSS_MEM_90'
  location: location
  properties: {
    description: 'Available Memory Percentage <= 10 (CRITICAL)'
    severity: 1
    enabled: true
    scopes: [ resourceGroup().id ]
    targetResourceType: 'Microsoft.Compute/virtualMachineScaleSets'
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
          metricNamespace: 'Microsoft.Compute/virtualMachineScaleSets'
          metricName: 'Available Memory Bytes'
          operator: 'LessThanOrEqual'
          threshold: 10
          timeAggregation: 'Average'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

