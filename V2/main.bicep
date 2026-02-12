param targetRegion string = resourceGroup().location

param logAnalyticsWorkspaceId string = ''

param actionGroupId string = ''
param aksClusterResourceId string = ''
param dbServerResourceId string = ''
param redisCacheResourceId string = ''
param appGatewayResourceId string = ''
param firewallResourceId string = ''
param expressRouteResourceId string = ''

param deployLinuxVM bool = true

param deployWindowsVM bool = true

param deployVMSS bool = true

param deployAKSNode bool = true

param deployDB bool = true

param deployRedis bool = true

param deployAppGateway bool = true

param deployFirewall bool = true

param deployExpressRoute bool = false
param vmMetricUseSubscriptionScope bool = false

var vmMetricAlertScopeId = vmMetricUseSubscriptionScope ? subscription().id : resourceGroup().id

// Resource alert modules

module r1 './LinuxVM/linuxvm_alerts.bicep' = if (deployLinuxVM) {
  name: 'deploy-linuxvm-alerts'
  params: {
    targetRegion: targetRegion
    logAnalyticsWorkspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
    alertScopeId: vmMetricAlertScopeId
  }
}

module r2 './WindowsVM/windowsvm_alerts.bicep' = if (deployWindowsVM) {
  name: 'deploy-windowsvm-alerts'
  params: {
    targetRegion: targetRegion
    logAnalyticsWorkspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
    alertScopeId: vmMetricAlertScopeId
  }
}

module r3 './VMSS/vmss_alerts.bicep' = if (deployVMSS) {
  name: 'deploy-vmss-alerts'
  params: {
    targetRegion: targetRegion
    logAnalyticsWorkspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
  }
}

module r4 './AKSNode/aksnode_alerts.bicep' = if (deployAKSNode) {
  name: 'deploy-aksnode-alerts'
  params: {
    actionGroupId: actionGroupId
    aksClusterResourceId: aksClusterResourceId
  }
}

module r5 './DB/db_alerts.bicep' = if (deployDB) {
  name: 'deploy-db-alerts'
  params: {
    actionGroupId: actionGroupId
    dbServerResourceId: dbServerResourceId
  }
}

module r6 './Redis/redis_alerts.bicep' = if (deployRedis) {
  name: 'deploy-redis-alerts'
  params: {
    actionGroupId: actionGroupId
    redisCacheResourceId: redisCacheResourceId
  }
}

module r7 './AppGateway/appgateway_alerts.bicep' = if (deployAppGateway) {
  name: 'deploy-appgateway-alerts'
  params: {
    actionGroupId: actionGroupId
    appGatewayResourceId: appGatewayResourceId
  }
}

module r8 './Firewall/firewall_alerts.bicep' = if (deployFirewall) {
  name: 'deploy-firewall-alerts'
  params: {
    actionGroupId: actionGroupId
    firewallResourceId: firewallResourceId
  }
}

module r9 './ExpressRoute/expressroute_alerts.bicep' = if (deployExpressRoute) {
  name: 'deploy-expressroute-alerts'
  params: {
    actionGroupId: actionGroupId
    expressRouteResourceId: expressRouteResourceId
  }
}
