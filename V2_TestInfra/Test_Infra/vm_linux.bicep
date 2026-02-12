param location string
param prefix string
param subnetId string
param adminUsername string
@secure()
param adminPassword string
param dcrId string // Data Collection Rule ID (로그 수집용)

// Public IP
resource pip 'Microsoft.Network/publicIPAddresses@2021-02-01' = {
  name: '${prefix}-linux-pip'
  location: location
  sku: { name: 'Standard' }
  properties: { publicIPAllocationMethod: 'Static' }
}

// NIC
resource nic 'Microsoft.Network/networkInterfaces@2021-02-01' = {
  name: '${prefix}-linux-nic'
  location: location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: { id: pip.id }
          subnet: { id: subnetId }
        }
      }
    ]
  }
}

// VM
resource vm 'Microsoft.Compute/virtualMachines@2021-03-01' = {
  name: '${prefix}-linux-vm'
  location: location
  properties: {
    hardwareProfile: { vmSize: 'Standard_B2s' }
    osProfile: {
      computerName: 'linuxvm'
      adminUsername: adminUsername
      adminPassword: adminPassword
    }
    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: 'UbuntuServer'
        sku: '18.04-LTS'
        version: 'latest'
      }
      osDisk: { createOption: 'FromImage' }
    }
    networkProfile: {
      networkInterfaces: [ { id: nic.id } ]
    }
  }
}

// Extension: Azure Monitor Agent
resource ama 'Microsoft.Compute/virtualMachines/extensions@2021-03-01' = {
  parent: vm
  name: 'AzureMonitorLinuxAgent'
  location: location
  properties: {
    publisher: 'Microsoft.Azure.Monitor'
    type: 'AzureMonitorLinuxAgent'
    typeHandlerVersion: '1.0'
    autoUpgradeMinorVersion: true
  }
}

// DCR Association
resource dcrAssoc 'Microsoft.Insights/dataCollectionRuleAssociations@2021-04-01' = {
  name: 'configurationAccessEndpoint'
  scope: vm
  properties: {
    dataCollectionRuleId: dcrId
  }
}
