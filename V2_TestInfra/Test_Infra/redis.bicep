param location string
param prefix string

resource redis 'Microsoft.Cache/Redis@2021-06-01' = {
  name: '${prefix}-redis'
  location: location
  properties: {
    sku: {
      name: 'Basic'
      family: 'C'
      capacity: 0 // C0 (250MB)
    }
  }
}

output redisId string = redis.id
