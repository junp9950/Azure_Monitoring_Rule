param location string
param prefix string
param subnetId string
param adminUsername string
@secure()
param adminPassword string
param dcrId string

// Public IP
resource pip 'Microsoft.Network/publicIPAddresses@2021-02-01' = {
  name: '${prefix}-win-pip'
  location: location
  sku: { name: 'Standard' }
  properties: { publicIPAllocationMethod: 'Static' }
}

// NIC
resource nic 'Microsoft.Network/networkInterfaces@2021-02-01' = {
  name: '${prefix}-win-nic'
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
  name: '${prefix}-win-vm'
  location: location
  properties: {
    hardwareProfile: { vmSize: 'Standard_B2s' }
    osProfile: {
      computerName: 'winvm'
      adminUsername: adminUsername
      adminPassword: adminPassword
    }
    storageProfile: {
      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer: 'WindowsServer'
        sku: '2019-Datacenter'
        version: 'latest'
      }
      osDisk: { createOption: 'FromImage' }
    }
    networkProfile: {
      networkInterfaces: [ { id: nic.id } ]
    }
  }
}

// Extension: Azure Monitor Windows Agent
resource ama 'Microsoft.Compute/virtualMachines/extensions@2021-03-01' = {
  parent: vm
  name: 'AzureMonitorWindowsAgent'
  location: location
  properties: {
    publisher: 'Microsoft.Azure.Monitor'
    type: 'AzureMonitorWindowsAgent'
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
