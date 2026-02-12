param location string = resourceGroup().location
param prefix string = 'test-mon-v2'
param adminUsername string = 'azureuser'
@secure()
param adminPassword string

param deployLinuxVM bool = true
param deployWindowsVM bool = true
param deployVMSS bool = true
param deployAKS bool = true
param deployDB bool = true
param deployRedis bool = true
param deployAppGateway bool = true
param deployFirewall bool = true
param deployExpressRoute bool = false
param deployAlerts bool = true

param expressRouteServiceProviderName string = 'Equinix'
param expressRoutePeeringLocation string = 'Silicon Valley'
param expressRouteBandwidthInMbps int = 50

// 1. Monitoring Base Infra (LAW, DCR)
module monInfra '../Infra/monitoring_infra.bicep' = {
  name: 'deploy-mon-infra'
  params: {
    location: location
    workspaceName: '${prefix}-law'
    dcrNamePrefix: prefix
  }
}

// 2. Network
module net 'network.bicep' = {
  name: 'deploy-network'
  params: {
    location: location
    prefix: prefix
  }
}

// 3. Action Group
module ag 'action_group.bicep' = {
  name: 'deploy-action-group'
  params: {
    prefix: prefix
  }
}

// 4. VM (Linux)
module vmLinux 'vm_linux.bicep' = if (deployLinuxVM) {
  name: 'deploy-vm-linux'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.defaultSubnetId
    adminUsername: adminUsername
    adminPassword: adminPassword
    dcrId: monInfra.outputs.dcrLinuxId
  }
}

// 5. VM (Windows)
module vmWindows 'vm_windows.bicep' = if (deployWindowsVM) {
  name: 'deploy-vm-windows'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.defaultSubnetId
    adminUsername: adminUsername
    adminPassword: adminPassword
    dcrId: monInfra.outputs.dcrWindowsId
  }
}

// 6. VMSS
module vmss 'vmss.bicep' = if (deployVMSS) {
  name: 'deploy-vmss'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.defaultSubnetId
    adminUsername: adminUsername
    adminPassword: adminPassword
    dcrId: monInfra.outputs.dcrLinuxId
  }
}

// 7. AKS
module aks 'aks.bicep' = if (deployAKS) {
  name: 'deploy-aks'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.aksSubnetId
    logAnalyticsWorkspaceId: monInfra.outputs.logAnalyticsWorkspaceId
  }
}

// 8. DB (MySQL)
module db 'db.bicep' = if (deployDB) {
  name: 'deploy-db'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.dbSubnetId
    adminUsername: adminUsername
    adminPassword: adminPassword
  }
}

// 9. Redis
module redis 'redis.bicep' = if (deployRedis) {
  name: 'deploy-redis'
  params: {
    location: location
    prefix: prefix
  }
}

// 10. App Gateway
module appgw 'app_gateway.bicep' = if (deployAppGateway) {
  name: 'deploy-appgw'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.appGatewaySubnetId
  }
}

// 11. Azure Firewall
module firewall 'firewall.bicep' = if (deployFirewall) {
  name: 'deploy-firewall'
  params: {
    location: location
    prefix: prefix
    subnetId: net.outputs.firewallSubnetId
  }
}

// 12. ExpressRoute (optional)
module er 'expressroute.bicep' = if (deployExpressRoute) {
  name: 'deploy-expressroute'
  params: {
    location: location
    prefix: prefix
    serviceProviderName: expressRouteServiceProviderName
    peeringLocation: expressRoutePeeringLocation
    bandwidthInMbps: expressRouteBandwidthInMbps
  }
}

// Resource IDs are deterministic by naming convention and avoid null module output references.
var aksResourceId = resourceId('Microsoft.ContainerService/managedClusters', '${prefix}-aks')
var dbResourceId = resourceId('Microsoft.DBforMySQL/flexibleServers', '${prefix}-mysql')
var redisResourceId = resourceId('Microsoft.Cache/Redis', '${prefix}-redis')
var appGatewayResourceId = resourceId('Microsoft.Network/applicationGateways', '${prefix}-appgw')
var firewallResourceId = resourceId('Microsoft.Network/azureFirewalls', '${prefix}-fw')
var expressRouteResourceId = resourceId('Microsoft.Network/expressRouteCircuits', '${prefix}-er')

// 13. Deploy V2 alerts against the test resources
module alerts '../../V2/main.bicep' = if (deployAlerts) {
  name: 'deploy-v2-alerts'
  params: {
    targetRegion: location
    logAnalyticsWorkspaceId: monInfra.outputs.logAnalyticsWorkspaceId
    actionGroupId: ag.outputs.actionGroupId
    aksClusterResourceId: deployAKS ? aksResourceId : ''
    dbServerResourceId: deployDB ? dbResourceId : ''
    redisCacheResourceId: deployRedis ? redisResourceId : ''
    appGatewayResourceId: deployAppGateway ? appGatewayResourceId : ''
    firewallResourceId: deployFirewall ? firewallResourceId : ''
    expressRouteResourceId: deployExpressRoute ? expressRouteResourceId : ''
    deployLinuxVM: deployLinuxVM
    deployWindowsVM: deployWindowsVM
    deployVMSS: deployVMSS
    deployAKSNode: deployAKS
    deployDB: deployDB
    deployRedis: deployRedis
    deployAppGateway: deployAppGateway
    deployFirewall: deployFirewall
    deployExpressRoute: deployExpressRoute
  }
}

output logAnalyticsWorkspaceId string = monInfra.outputs.logAnalyticsWorkspaceId
output actionGroupId string = ag.outputs.actionGroupId
