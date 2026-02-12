param location string = 'koreacentral'
param workspaceId string
param actionGroupId string = ''

resource alert 'Microsoft.Insights/scheduledQueryRules@2021-08-01' = {
  name: '[LinuxVM]VM_Total_Disk_Usage_95'
  location: location
  properties: {
    displayName: '[LinuxVM]VM_Total_Disk_Usage_95'
    description: 'UsedDisk > 95 (FATAL)'
    severity: 0
    enabled: true
    evaluationFrequency: 'PT5M'
    windowSize: 'PT5M'
    scopes: [ workspaceId ]
    targetResourceTypes: [ 'Microsoft.OperationalInsights/workspaces' ]
    criteria: {
      allOf: [
        {
          query: '''
            Perf
| where ObjectName == "Logical Disk" and CounterName == "% Used Space"
| where InstanceName !in ("_Total", "HarddiskVolume1")
| summarize AggregatedValue = max(CounterValue) by Computer, InstanceName, bin(TimeGenerated, 5m)
          '''
          timeAggregation: 'Maximum'
          metricMeasureColumn: 'AggregatedValue'
          dimensions: [
            { name: 'Computer', operator: 'Include', values: ['*'] }
            { name: 'InstanceName', operator: 'Include', values: ['*'] }
          ]
          operator: 'GreaterThan'
          threshold: 95
          failingPeriods: {
            numberOfEvaluationPeriods: 1
            minFailingPeriodsToAlert: 1
          }
        }
      ]
    }
    autoMitigate: false
    actions: {
      actionGroups: empty(actionGroupId) ? [] : [ actionGroupId ]
    }
  }
}
