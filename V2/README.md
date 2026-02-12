# V2 모니터링 템플릿

`V2` 폴더는 Azure 모니터링 **경고 규칙 전용** Bicep 템플릿입니다.
테스트용 인프라는 분리되어 있으며, 이 폴더만 배포하면 테스트 리소스는 생성되지 않습니다.

## 폴더 구성
- `main.bicep`: 경고 규칙 통합 배포 진입점
- `<리소스>/<리소스>_alerts.bicep`: 리소스별 경고 모듈 묶음
- `<리소스>/Metric_Alert/*.bicep`: 메트릭 기반 경고 규칙
- `<리소스>/Log_Alert/*.bicep`: Log Analytics 기반 경고 규칙
- `main.parameters.example.json`: 운영 배포용 파라미터 예시

테스트 인프라는 별도 폴더:
- `../V2_TestInfra/Test_Infra/main_test_infra.bicep`

## 경고 규칙만 배포
1. 대상 리소스 ID를 준비합니다.
- `aksClusterResourceId`
- `dbServerResourceId`
- `redisCacheResourceId`
- `appGatewayResourceId`
- `firewallResourceId`
- `expressRouteResourceId` (선택)

2. 예시 파라미터 파일을 복사해서 실환경 값으로 수정 후 배포합니다.

```powershell
az deployment group create `
  --resource-group <리소스그룹명> `
  --template-file .\main.bicep `
  --parameters @.\main.parameters.example.json
```

## VM 경고를 구독 범위로 적용하는 방법
VM 메트릭 경고는 기본적으로 `resourceGroup().id` 스코프(현재 RG 내 VM 대상)입니다.
아래 옵션을 켜면 구독 내 VM 대상으로 확장됩니다.

- 파라미터: `vmMetricUseSubscriptionScope`
- 기본값: `false`
- 구독 범위 적용: `true`

예시:
```powershell
az deployment group create `
  --resource-group <리소스그룹명> `
  --template-file .\main.bicep `
  --parameters @.\main.parameters.example.json `
               vmMetricUseSubscriptionScope=true
```

주의:
- 구독 범위여도 `targetRegion`에 맞는 VM만 대상으로 동작합니다.
- 여러 리전 VM을 모두 커버하려면 리전별로 배포(또는 리전별 파이프라인 분리)하는 방식이 안전합니다.
- 권한은 대상 구독에서 경고 규칙 생성 권한이 필요합니다.

## 참고
- `deployExpressRoute` 기본값은 `false`입니다.
- Firewall 지연 메트릭은 `FirewallLatencyPng`를 사용합니다.
