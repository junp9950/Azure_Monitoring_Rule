param actionGroupId string = ''
param redisCacheResourceId string = ''

// Metric alerts
module m1 './Metric_Alert/Redis_CPU_90.bicep' = if (!empty(redisCacheResourceId)) {
  name: 'redis-m1'
  params: {
    targetResourceId: redisCacheResourceId
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/Redis_Memory_90.bicep' = if (!empty(redisCacheResourceId)) {
  name: 'redis-m2'
  params: {
    targetResourceId: redisCacheResourceId
    actionGroupId: actionGroupId
  }
}

module m3 './Metric_Alert/Redis_CacheMiss_80.bicep' = if (!empty(redisCacheResourceId)) {
  name: 'redis-m3'
  params: {
    targetResourceId: redisCacheResourceId
    actionGroupId: actionGroupId
  }
}
