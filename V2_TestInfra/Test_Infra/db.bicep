param location string
param prefix string
param subnetId string
param adminUsername string
@secure()
param adminPassword string

// Private DNS Zone (Required for Flexible Server VNet integration)
resource privateDnsZone 'Microsoft.Network/privateDnsZones@2020-06-01' = {
  name: '${prefix}.mysql.database.azure.com'
  location: 'global'
}

resource privateDnsZoneLink 'Microsoft.Network/privateDnsZones/virtualNetworkLinks@2020-06-01' = {
  parent: privateDnsZone
  name: '${prefix}-link'
  location: 'global'
  properties: {
    registrationEnabled: false
    virtualNetwork: {
      id: split(subnetId, '/subnets/')[0] // Extract VNet ID
    }
  }
}

resource mysql 'Microsoft.DBforMySQL/flexibleServers@2021-05-01' = {
  name: '${prefix}-mysql'
  location: location
  sku: {
    name: 'Standard_B1ms'
    tier: 'Burstable'
  }
  properties: {
    administratorLogin: adminUsername
    administratorLoginPassword: adminPassword
    version: '5.7'
    network: {
      delegatedSubnetResourceId: subnetId
      privateDnsZoneResourceId: privateDnsZone.id
    }
  }
  dependsOn: [ privateDnsZoneLink ]
}

output dbId string = mysql.id
