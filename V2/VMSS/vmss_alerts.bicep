param targetRegion string

param logAnalyticsWorkspaceId string = ''

param actionGroupId string = ''

var useLog = !empty(logAnalyticsWorkspaceId)

// Metric alerts

module m1 './Metric_Alert/VMSS_CPU_95.bicep' = {
  name: 'vmss-m1'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
  }
}

module m2 './Metric_Alert/VMSS_CPU_90.bicep' = {
  name: 'vmss-m2'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
  }
}

module m3 './Metric_Alert/VMSS_MEM_95.bicep' = {
  name: 'vmss-m3'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
  }
}

module m4 './Metric_Alert/VMSS_MEM_90.bicep' = {
  name: 'vmss-m4'
  params: {
    targetResourceRegion: targetRegion
    actionGroupId: actionGroupId
  }
}

// Log alerts

module l5 './Log_Alert/VMSS_Disk_95.bicep' = if (useLog) {
  name: 'vmss-l5'
  params: {
    location: targetRegion
    workspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
  }
}

module l6 './Log_Alert/VMSS_Disk_90.bicep' = if (useLog) {
  name: 'vmss-l6'
  params: {
    location: targetRegion
    workspaceId: logAnalyticsWorkspaceId
    actionGroupId: actionGroupId
  }
}
