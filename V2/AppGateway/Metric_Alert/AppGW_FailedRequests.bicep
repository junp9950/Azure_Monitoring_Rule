param targetResourceId string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[AppGateway]AppGW_FailedRequests'
  location: location
  properties: {
    description: 'FailedRequests > 10 (CRITICAL)'
    severity: 1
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
          metricNamespace: 'Microsoft.Network/applicationGateways'
          metricName: 'FailedRequests'
          operator: 'GreaterThan'
          threshold: 10
          timeAggregation: 'Total'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

