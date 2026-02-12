param actionGroupId string = ''
param dbServerResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/DB_CPU_90.bicep' = if (!empty(dbServerResourceId)) {
  name: 'db-m1'
  params: {
    targetResourceId: dbServerResourceId
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/DB_Memory_90.bicep' = if (!empty(dbServerResourceId)) {
  name: 'db-m2'
  params: {
    targetResourceId: dbServerResourceId
    actionGroupId: actionGroupId
  }
}

module m3 './Metric_Alert/DB_Storage_90.bicep' = if (!empty(dbServerResourceId)) {
  name: 'db-m3'
  params: {
    targetResourceId: dbServerResourceId
    actionGroupId: actionGroupId
  }
}
