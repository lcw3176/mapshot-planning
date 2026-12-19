# 템플릿 제작: 빠진 설정을 알림 하나로

> 상태: 운영 중(2026-12-20 배포, 운영 확인 pass: 막힘 경로 알림·`template_blocked`). 4주 뒤 GA4 로 판정
> 시작: 2026-12-20 · 관련 레포: Front
> 관련 PR: Mapshot-Front#111 · mapshot-planning#45

## 왜 하나

- 처음 온 사용자는 `지도 종류`와 `출력 회사`가 비어 있다(`Mapshot-Front:src/store/map.js` state `baseMap: ''`, `company: ''`, `init()` 에서도 `baseMap = ''`). 저장된 설정이 있으면 `loadSettings()` 가 덮어쓰므로, 저장값이 없는 브라우저에서만 생긴다.
- `startCapture()` 는 조건마다 alert 를 하나 띄우고 return 한다. 순서는 범위 → 좌표 → 반경 → 지도 종류 → 출력 회사 → (레이어만 출력이면) 레이어. 처음 온 사용자는 버튼을 누를 때마다 다음 alert 를 하나씩 만난다(범위까지 없으면 세 번).
- 도시소식이 켜져 있으면 지도 클릭이 범위를 잡지 않는다(`mapOnClick`). 이때 alert 는 '캡처 범위를 선택해 주세요'뿐이라 왜 클릭이 안 먹는지 알 수 없다.
- 에러를 하나씩 차례로 보여 주는 방식은 사용자를 답답하게 한다는 보고가 있다([Smashing](https://smashingmagazine.com/2022/09/inline-validation-web-forms-ux/), [CMS 디자인 시스템](https://design.cms.gov/patterns/Forms/error-validation/)). 맵샷 사용자가 실제로 여기서 얼마나 막히는지는 추정이다. 아래 숫자로 잰다.

## 무엇을 만드나 (첫 조각)

- `Mapshot-Front:src/assets/js/captureCheck.js`
  - `missingCaptureSettings({ hasRange, hasCoord, radius, baseMap, company, onlyLayers, layers })` → 빠진 키 배열을 지금 검사 순서대로 돌려준다. 키는 `range`(범위 또는 좌표 없음), `radius`, `baseMap`, `company`(레이어만 출력이 아닐 때), `layers`(레이어만 출력일 때).
  - 빈 값 판정은 지금 `isEmpty` 와 같다(`undefined`, `null`, `''`, `'null'`, 길이 0, 빈 객체).
  - 카카오 SDK 와 window 에 기대지 않는다.
- 같은 파일의 `missingSettingsMessage(missing, { pressEnabled })` → alert 문구.
  - 첫 줄은 '템플릿을 만들려면 먼저'이고, 항목마다 한 줄씩 붙인다.
  - `range` 이면서 도시소식이 켜져 있으면 '도시소식을 끄고 지도를 클릭해 분홍 범위 잡기'라고 쓴다.
- `startCapture()`: 빠진 것이 있으면 `template_blocked` 를 보내고, alert 를 한 번 띄운 뒤 return 한다. 없으면 `template_open` 을 보내고 지금과 같은 `makeTrace` → `make*Template` 로 간다.
- GA4 는 지도 화면(SPA)에서만 보낸다. `trackPlace` 와 같은 방식(try/catch, 실패해도 흐름은 그대로)을 쓴다.
  - `template_open`: `{ company, base_map, only_layers }`. 고정된 선택지 값만 담는다.
  - `template_blocked`: `{ missing: 'baseMap,company' }`. 키 이름만 담는다.
- `mapshot-planning:.claude/skills/post-deploy-qa/SKILL.md` 32행: '안 고르면 지도 종류 알림만 뜬다'를 '빠진 설정이 알림 하나에 모두 나온다'로 고친다.

## 이번에 안 하는 것

- 기본값 채우기: 새 사용자가 받는 템플릿 주소 값과 결과물이 바뀐다.
- 빠진 패널 자동 펼치기, 패널 제목의 '선택 필요' 표시, 버튼 아래 안내 줄, 모바일 `scrollIntoView`: 다음 조각으로 미루고 `template_blocked` 숫자를 본 뒤 정한다.
- `makeTrace`, `make*Template`, 템플릿 주소 쿼리 변경
- 팝업 차단 alert 변경
- 템플릿 페이지(`/map/*`)에 GA 달기: 주소에 좌표가 있다.
- 지도 위 토스트·오버레이: 캡처를 가린다(`architecture/constraints.md` 10번).

## 화면

- '템플릿 제작'을 누르면 브라우저 알림이 한 번만 뜬다. 예:
  ```
  템플릿을 만들려면 먼저
  · 지도를 클릭해 분홍 범위 잡기
  · 지도 종류 고르기
  · 출력 회사 고르기
  ```
- 설정이 다 채워져 있으면 지금과 똑같이 새 탭이 열린다. 다른 화면 변화는 없다.

## 한계 점검

- 결과물과 템플릿 주소는 바꾸지 않는다(constraints 12번).
- 좌표·주소·범위는 GA 에도 화면에도 새로 내보내지 않는다(1번, 7번).
- 비용, 외부 API, 템플릿 호출량 변화는 없다(검증에서 막힌 경우 `/map/**` 호출은 그대로 0).
- 광고 배치는 바꾸지 않는다.

## 결정

- 범위 없음과 좌표 없음은 사용자에게 같은 일(지도 클릭)이라 키 `range` 하나로 묶는다. 판정은 두 조건의 OR 로 지금과 같다.
- `template_open` 은 검사 통과 직후에 보낸다. 팝업이 막힌 경우도 열기 시도로 센다. `make*Template` 안에는 넣지 않는다.
- 검증 alert 는 하나로 합친다. 버튼 비활성화는 하지 않는다. 모바일에는 hover 가 없고, 왜 막혔는지 알려 주지 못한다.
- 패널 표시와 펼치기는 이번에 하지 않는다. 지도 핵심 흐름이라 가장 작은 변경부터 낸다.

## 코드 리뷰에서 정한 것

- GA4 로 보내기 전에 `company`·`base_map` 을 고정 선택지(`companyArr`·`baseMapArr` 값)와 맞춰 보고, 선택지 밖의 값(localStorage 에 깨진 값이 들어온 경우)은 `other`, 빈 값은 `none` 으로 보낸다. 좌표·주소가 값으로 새지 않게 한다.
- `template_open` 은 `make*Template` 이 실제로 불리는 경우(레이어만 출력이거나 회사가 naver·kakao·google)에만 센다. 저장값이 깨져 어느 템플릿도 안 열리는데 열기 수가 부풀지 않게 한다.

## 확인 방법

1. node 스크립트로 새 함수와 지금 if 문을 같은 입력표에 돌려 판정이 같은지 본다(첫 번째로 빠진 항목이 지금 alert 와 같은지). 입력표에는 빈 값, `'null'` 문자열, `null`, onlyLayers × layers 빈 값·있음, company 빈 값 + onlyLayers 를 넣는다. 출력은 `work/review/` 에 남긴다.
2. 가짜 `window.kakao` 로 지도 화면을 띄운다. localStorage 가 빈 상태에서 범위 없이 누르면 알림이 한 번, 세 줄로 떠야 한다.
3. 범위만 잡고 누르면 두 줄이다. 지도 종류만 고르고 누르면 한 줄이다.
4. 모두 고르고 누르면 새 탭 주소의 쿼리가 변경 전 빌드와 같아야 한다.
5. 도시소식을 켠 채 누르면 '도시소식을 끄고' 문구가 나와야 한다. 레이어만 출력을 켜고 레이어 없이 누르면 레이어 줄이 나와야 한다.
6. GA4 collect 요청에 `template_blocked`·`template_open` 이 나가고, 좌표·주소가 없어야 한다.
7. 팝업을 차단하면 기존 팝업 차단 알림이 그대로 떠야 한다.

## 잘됐는지 볼 숫자

- 처음 일주일을 기준선으로 삼는다(지금은 관련 이벤트가 없다). GA4 는 수집 중이다(`plans/2026-12-delivery-channels`).
- 4주 뒤 GA4 로 판정한다.
  - `template_blocked` 1회당 같은 세션의 `template_open` 비율: 막힌 뒤 결국 만들었나
  - `missing` 분포
- 막힌 세션이 대개 한 번 막히고 만들면 이번 조각으로 충분하다. `blocked` 가 반복되거나 `open` 으로 이어지지 않으면 다음 조각을 연다.

## 다음 조각

- 빠진 설정 패널 자동 펼치기와 '선택 필요' 표시
- 모바일에서 첫 번째로 빠진 패널로 스크롤

## 확인할 것 / 남은 일

- [ ] 4주 뒤 `template_blocked` / `template_open` 판정
