param actionGroupId string = ''
param aksClusterResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/AKS_Node_CPU_90.bicep' = if (!empty(aksClusterResourceId)) {
  name: 'aksnode-m1'
  params: {
    targetResourceId: aksClusterResourceId
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/AKS_Node_Memory_90.bicep' = if (!empty(aksClusterResourceId)) {
  name: 'aksnode-m2'
  params: {
    targetResourceId: aksClusterResourceId
    actionGroupId: actionGroupId
  }
}

module m3 './Metric_Alert/AKS_Node_Disk_90.bicep' = if (!empty(aksClusterResourceId)) {
  name: 'aksnode-m3'
  params: {
    targetResourceId: aksClusterResourceId
    actionGroupId: actionGroupId
  }
}
