param actionGroupId string = ''
param expressRouteResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/ER_BGP_Availability.bicep' = if (!empty(expressRouteResourceId)) {
  name: 'expressroute-m1'
  params: {
    targetResourceId: expressRouteResourceId
    actionGroupId: actionGroupId
  }
}
