param location string = resourceGroup().location
param workspaceName string = 'log-monitoring-workspace'
param dcrNamePrefix string = 'monitoring'

resource law 'Microsoft.OperationalInsights/workspaces@2021-06-01' = {
  name: workspaceName
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
  }
}

resource dcrLinux 'Microsoft.Insights/dataCollectionRules@2021-04-01' = {
  name: '${dcrNamePrefix}-dcr-linux'
  location: location
  properties: {
    dataSources: {
      performanceCounters: [
        {
          streams: [ 'Microsoft-Perf' ]
          samplingFrequencyInSeconds: 60
          counterSpecifiers: [
            '\\Logical Disk(*)\\% Used Space'
            '\\Logical Disk(*)\\% Used Inodes'
            '\\Logical Disk(*) \\Free Megabytes'
            '\\Memory \\% Used Memory'
            '\\Memory \\Available MBytes'
            '\\Process(*) \\Thread Count'
            '\\Process(*) \\% Processor Time'
          ]
          name: 'linuxPerfCounters'
        }
      ]
      syslog: [
        {
          streams: [ 'Microsoft-Syslog' ]
          facilityNames: [ 'auth', 'authpriv', 'cron', 'daemon', 'kern', 'syslog', 'user' ]
          logLevels: [ 'Alert', 'Critical', 'Error', 'Emergency', 'Warning' ]
          name: 'linuxSyslog'
        }
      ]
    }
    destinations: {
      logAnalytics: [
        {
          workspaceResourceId: law.id
          name: 'lawDestination'
        }
      ]
    }
    dataFlows: [
      {
        streams: [ 'Microsoft-Perf', 'Microsoft-Syslog' ]
        destinations: [ 'lawDestination' ]
      }
    ]
  }
}

resource dcrWindows 'Microsoft.Insights/dataCollectionRules@2021-04-01' = {
  name: '${dcrNamePrefix}-dcr-windows'
  location: location
  properties: {
    dataSources: {
      performanceCounters: [
        {
          streams: [ 'Microsoft-Perf' ]
          samplingFrequencyInSeconds: 60
          counterSpecifiers: [
            '\\LogicalDisk(*) \\% Free Space'
            '\\LogicalDisk(*) \\Free Megabytes'
            '\\Memory \\Available MBytes'
            '\\Memory \\% Committed Bytes In Use'
          ]
          name: 'windowsPerfCounters'
        }
      ]
      windowsEventLogs: [
        {
          streams: [ 'Microsoft-Event' ]
          xPathQueries: [
            'Application!*[System[(Level=1 or Level=2 or Level=3)]]'
            'System!*[System[(Level=1 or Level=2 or Level=3)]]'
          ]
          name: 'windowsEvents'
        }
      ]
    }
    destinations: {
      logAnalytics: [
        {
          workspaceResourceId: law.id
          name: 'lawDestination'
        }
      ]
    }
    dataFlows: [
      {
        streams: [ 'Microsoft-Perf', 'Microsoft-Event' ]
        destinations: [ 'lawDestination' ]
      }
    ]
  }
}

output logAnalyticsWorkspaceId string = law.id
output dcrLinuxId string = dcrLinux.id
output dcrWindowsId string = dcrWindows.id
