param actionGroupId string = ''
param appGatewayResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/AppGW_UnhealthyHost.bicep' = if (!empty(appGatewayResourceId)) {
  name: 'appgateway-m1'
  params: {
    targetResourceId: appGatewayResourceId
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/AppGW_FailedRequests.bicep' = if (!empty(appGatewayResourceId)) {
  name: 'appgateway-m2'
  params: {
    targetResourceId: appGatewayResourceId
    actionGroupId: actionGroupId
  }
}
