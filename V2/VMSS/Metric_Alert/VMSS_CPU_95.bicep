param targetResourceRegion string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[VMSS]VMSS_CPU_95'
  location: location
  properties: {
    description: 'Percentage CPU >= 95 (FATAL)'
    severity: 0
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
          metricName: 'Percentage CPU'
          operator: 'GreaterThanOrEqual'
          threshold: 95
          timeAggregation: 'Maximum'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

