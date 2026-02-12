param targetResourceId string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[AKSNode]AKS_Node_Memory_90'
  location: location
  properties: {
    description: 'node_memory_working_set_percentage > 90 (FATAL)'
    severity: 0
    enabled: true
    scopes: [ targetResourceId ]
    evaluationFrequency: 'PT5M'
    windowSize: 'PT5M'
    criteria: {
      'odata.type': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'
      allOf: [
        {
          name: 'Metric1'
          criterionType: 'StaticThresholdCriterion'
          skipMetricValidation: true
          metricNamespace: 'Insights.Container/nodes'
          metricName: 'memoryWorkingSetPercentage'
          operator: 'GreaterThan'
          threshold: 90
          timeAggregation: 'Average'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

