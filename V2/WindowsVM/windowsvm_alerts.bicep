param targetRegion string

param logAnalyticsWorkspaceId string = ''

param actionGroupId string = ''
param alertScopeId string = resourceGroup().id

var useLog = !empty(logAnalyticsWorkspaceId)

// Metric alerts

module m1 './Metric_Alert/VM_Total_CPU_MAX_95.bicep' = {
  name: 'windowsvm-m1'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
    alertScopeId: alertScopeId
  }
}

module m2 './Metric_Alert/VM_Total_CPU_MAX_90.bicep' = {
  name: 'windowsvm-m2'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
    alertScopeId: alertScopeId
  }
}

module m3 './Metric_Alert/VM_Total_MEM_AVG_95.bicep' = {
  name: 'windowsvm-m3'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
    alertScopeId: alertScopeId
  }
}

module m4 './Metric_Alert/VM_Total_MEM_AVG_90.bicep' = {
  name: 'windowsvm-m4'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
    alertScopeId: alertScopeId
  }
}

// Log alerts

module l5 './Log_Alert/Disk_Usage_95.bicep' = if (useLog) {
  name: 'windowsvm-l5'
  params: {
    location: targetRegion
    workspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
  }
}

module l6 './Log_Alert/Disk_Usage_90.bicep' = if (useLog) {
  name: 'windowsvm-l6'
  params: {
    location: targetRegion
    workspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
  }
}
