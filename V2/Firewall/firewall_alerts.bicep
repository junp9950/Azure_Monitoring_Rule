param actionGroupId string = ''
param firewallResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/FW_HealthState.bicep' = if (!empty(firewallResourceId)) {
  name: 'firewall-m1'
  params: {
    targetResourceId: firewallResourceId
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/FW_LatencyProbe.bicep' = if (!empty(firewallResourceId)) {
  name: 'firewall-m2'
  params: {
    targetResourceId: firewallResourceId
    actionGroupId: actionGroupId
  }
}
