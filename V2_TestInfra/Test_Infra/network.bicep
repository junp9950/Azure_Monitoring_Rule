param location string
param prefix string

resource vnet 'Microsoft.Network/virtualNetworks@2021-02-01' = {
  name: '${prefix}-vnet'
  location: location
  properties: {
    addressSpace: { addressPrefixes: [ '10.0.0.0/16' ] }
    subnets: [
      {
        name: 'default'
        properties: { addressPrefix: '10.0.0.0/24' }
      }
      {
        name: 'aks-subnet'
        properties: { addressPrefix: '10.0.4.0/22' }
      }
      {
        name: 'db-subnet'
        properties: { 
          addressPrefix: '10.0.2.0/24' 
          delegations: [ { name: 'mysql', properties: { serviceName: 'Microsoft.DBforMySQL/flexibleServers' } } ]
        }
      }
      {
        name: 'appGatewaySubnet'
        properties: {
          addressPrefix: '10.0.8.0/24'
        }
      }
      {
        name: 'AzureFirewallSubnet'
        properties: {
          addressPrefix: '10.0.9.0/26'
        }
      }
    ]
  }
}

output vnetId string = vnet.id
output defaultSubnetId string = vnet.properties.subnets[0].id
output aksSubnetId string = vnet.properties.subnets[1].id
output dbSubnetId string = vnet.properties.subnets[2].id
output appGatewaySubnetId string = vnet.properties.subnets[3].id
output firewallSubnetId string = vnet.properties.subnets[4].id
