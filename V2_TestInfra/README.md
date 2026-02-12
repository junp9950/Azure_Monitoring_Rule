# V2 테스트 인프라

이 폴더는 `V2` 운영 경고 템플릿과 분리된 **테스트 전용 인프라**입니다.

## 목적
- 경고 규칙 검증용 임시 리소스 생성
- 필요 시 `V2/main.bicep` 경고 규칙까지 함께 배포

## 진입점
- `Test_Infra/main_test_infra.bicep`

## 배포 예시
```powershell
az deployment group create `
  --resource-group <리소스그룹명> `
  --template-file .\V2_TestInfra\Test_Infra\main_test_infra.bicep `
  --parameters location=koreacentral `
              prefix=test-mon-v2 `
              adminUsername=azureuser `
              adminPassword='<강한비밀번호>' `
              deployLinuxVM=true `
              deployWindowsVM=true `
              deployVMSS=true `
              deployAKS=true `
              deployDB=true `
              deployRedis=true `
              deployAppGateway=true `
              deployFirewall=true `
              deployExpressRoute=false `
              deployAlerts=true
```

## 주요 파라미터
- `deployExpressRoute`: 기본 `false` (비용/회선 제약으로 선택 배포)
- `deployAlerts`: `true`면 테스트 인프라 배포 후 `V2/main.bicep` 경고 규칙도 함께 배포
