param location string
param prefix string
param subnetId string
param adminUsername string
@secure()
param adminPassword string
param dcrId string

resource vmss 'Microsoft.Compute/virtualMachineScaleSets@2021-03-01' = {
  name: '${prefix}-vmss'
  location: location
  properties: {
    upgradePolicy: { mode: 'Manual' }
    virtualMachineProfile: {
      storageProfile: {
        imageReference: {
          publisher: 'Canonical'
          offer: 'UbuntuServer'
          sku: '18.04-LTS'
          version: 'latest'
        }
        osDisk: { createOption: 'FromImage' }
      }
      osProfile: {
        computerNamePrefix: 'vmss'
        adminUsername: adminUsername
        adminPassword: adminPassword
      }
      networkProfile: {
        networkInterfaceConfigurations: [
          {
            name: 'nic'
            properties: {
              primary: true
              ipConfigurations: [
                {
                  name: 'ipconfig'
                  properties: { subnet: { id: subnetId } }
                }
              ]
            }
          }
        ]
      }
      extensionProfile: {
        extensions: [
          {
            name: 'AzureMonitorLinuxAgent'
            properties: {
              publisher: 'Microsoft.Azure.Monitor'
              type: 'AzureMonitorLinuxAgent'
              typeHandlerVersion: '1.0'
              autoUpgradeMinorVersion: true
            }
          }
        ]
      }
    }
  }
  sku: {
    name: 'Standard_B1s'
    tier: 'Standard'
    capacity: 2
  }
}

// DCR Association for VMSS
resource dcrAssoc 'Microsoft.Insights/dataCollectionRuleAssociations@2021-04-01' = {
  name: 'configurationAccessEndpoint'
  scope: vmss
  properties: {
    dataCollectionRuleId: dcrId
  }
}
