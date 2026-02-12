param location string
param prefix string
param subnetId string

resource pip 'Microsoft.Network/publicIPAddresses@2022-05-01' = {
  name: '${prefix}-fw-pip'
  location: location
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIPAllocationMethod: 'Static'
  }
}

resource firewallPolicy 'Microsoft.Network/firewallPolicies@2022-05-01' = {
  name: '${prefix}-fw-policy'
  location: location
  properties: {}
}

resource firewall 'Microsoft.Network/azureFirewalls@2022-05-01' = {
  name: '${prefix}-fw'
  location: location
  properties: {
    sku: {
      name: 'AZFW_VNet'
      tier: 'Standard'
    }
    firewallPolicy: {
      id: firewallPolicy.id
    }
    ipConfigurations: [
      {
        name: 'config1'
        properties: {
          subnet: {
            id: subnetId
          }
          publicIPAddress: {
            id: pip.id
          }
        }
      }
    ]
  }
}

output firewallId string = firewall.id
