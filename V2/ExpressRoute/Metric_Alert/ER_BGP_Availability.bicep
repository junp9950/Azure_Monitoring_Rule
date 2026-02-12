param targetResourceId string
param location string = 'global'
param actionGroupId string = ''

resource alert 'Microsoft.Insights/metricAlerts@2018-03-01' = {
  name: '[ExpressRoute]ER_BGP_Availability'
  location: location
  properties: {
    description: 'BgpAvailability <= 80 (CRITICAL)'
    severity: 1
    enabled: true
    scopes: [ targetResourceId ]
    evaluationFrequency: 'PT3M'
    windowSize: 'PT3M'
    criteria: {
      'odata.type': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'
      allOf: [
        {
          name: 'Metric1'
          criterionType: 'StaticThresholdCriterion'
          skipMetricValidation: true
          metricNamespace: 'Microsoft.Network/expressRouteCircuits'
          metricName: 'BgpAvailability'
          operator: 'LessThanOrEqual'
          threshold: 80
          timeAggregation: 'Average'
        }
      ]
    }
    actions: empty(actionGroupId) ? [] : [ { actionGroupId: actionGroupId, webHookProperties: {} } ]
  }
}

