# 운영 환경변수는 GitHub 에 적고, 배포할 때 서버 파일에 합친다

> 날짜: 2026-12-19 · 영향 레포: API / 운영 · https://github.com/lcw3176/Mapshot-API/pull/162

## 계기

환경변수 하나를 바꾸려면 매번 운영 서버(OCI)에 접속해 `environment.env` 를 고쳐야 했다. 밖에 있을 때는 바꿀 수 없었다.

## 결정

- `deploy-prod` 가 GitHub 에 적힌 항목을 서버의 `environment.env` 에 합친 뒤 컨테이너를 바꾼다.
- **안 적은 항목은 서버 값 그대로다.** 기존 키를 GitHub 로 옮기지 않는다.
- DB 이전과는 상관없다. 환경변수는 컨테이너가 켜질 때 읽는다.

## 쓰는 법

Mapshot-API 레포 Settings → Secrets and variables → Actions

| 이름 | 탭 | 넣는 것 |
|---|---|---|
| `PROD_ENV` | Variables | 보여도 되는 스위치. 예: `newsV2Mode=off` |
| `PROD_ENV_SECRETS` | Secrets | 키·비밀번호 |

1. `이름=값` 을 한 줄에 하나씩 적는다. 대소문자는 서버와 같게.
2. Actions → deploy-prod → Run workflow. `확인만` 을 켜면 바뀔 이름만 보고 끝난다.
3. 확인만을 끄고 다시 실행하면 적용된다(API 1분 남짓 중단).

- Secrets 는 저장 후 다시 볼 수 없다. 바꿀 키만 적으면 된다. 전에 적용된 값은 서버에 남는다.
- 적어 둔 동안은 서버 파일을 직접 고쳐도 다음 배포 때 덮인다.
- 줄을 지운다고 서버 값이 원래대로 돌아가지 않는다. 되돌리려면 원래 값을 적는다. 변수 삭제는 서버에서만 된다.

## 버린 선택지

- 모든 키를 GitHub Secrets 로 복사: 워크플로 기본 토큰은 Secrets 를 쓸 수 없어 권한이 큰 토큰을 따로 만들거나 키를 밖으로 꺼내야 한다. 얻는 건 같다.
- Doppler·Infisical: 계정과 장애 지점이 하나 는다.
- OCI Vault: 권한 설정과 연동 코드가 필요하다.
- 어드민 화면 스위치: 재시작 없이 바꿀 수 있지만 키에는 안 맞는다. 스위치를 자주 바꾸게 되면 다시 본다.

## 이 결정을 다시 볼 조건

- 서버를 옮기거나 새로 만들 때(GitHub 에 전체 값이 있는 게 아니다. 서버의 `environment.env` 가 원본이다).
