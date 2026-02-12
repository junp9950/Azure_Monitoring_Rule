param targetResourceId string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[Firewall]FW_LatencyProbe'
  location: location
  properties: {
    description: 'FirewallLatencyPng > 10 (CRITICAL)'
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
          metricNamespace: 'Microsoft.Network/azureFirewalls'
          metricName: 'FirewallLatencyPng'
          operator: 'GreaterThan'
          threshold: 10
          timeAggregation: 'Average'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

