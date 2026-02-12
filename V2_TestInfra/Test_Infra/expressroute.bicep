param location string
param prefix string
param serviceProviderName string = 'Equinix'
param peeringLocation string = 'Silicon Valley'
param bandwidthInMbps int = 50

resource er 'Microsoft.Network/expressRouteCircuits@2023-06-01' = {
  name: '${prefix}-er'
  location: location
  sku: {
    name: 'Standard_MeteredData'
    tier: 'Standard'
    family: 'MeteredData'
  }
  properties: {
    serviceProviderProperties: {
      serviceProviderName: serviceProviderName
      peeringLocation: peeringLocation
      bandwidthInMbps: bandwidthInMbps
    }
    allowClassicOperations: false
  }
}

output expressRouteId string = er.id
