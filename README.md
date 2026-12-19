# mapshot-planning

맵샷(kmapshot.com)의 기획·결정·공통 규칙을 모아두는 레포. 코드는 없다.

- 코드 레포: [Mapshot-API](https://github.com/lcw3176/Mapshot-API) (Spring Boot), [Mapshot-Front](https://github.com/lcw3176/Mapshot-Front) (Vue 3)
- 코드 레포에는 기획 문서를 두지 않는다. 각 레포의 `CLAUDE.md` 가 이 레포를 가리킨다.

## 구조

```
mapshot-planning/
├── README.md                 이 파일. 기획 목록도 여기서 관리
├── CLAUDE.md                 사람·AI가 이 레포에서 일할 때의 규칙
├── .claude/skills/           Claude Code 스킬 (post-deploy-qa: 배포 후 점검)
├── rules/                    규칙
│   ├── common-rules.md       두 레포 공통 규칙
│   ├── api-code.md           Mapshot-API 코드 규약
│   ├── front-code.md         Mapshot-Front 코드 규약
│   └── post-deploy-qa.md     배포 후 점검 목록
├── architecture/             시스템 구성 소개
│   ├── overview.md
│   └── constraints.md        바깥 한계(약관·외부 데이터·LLM·인프라)와 접은 길. 새 기능 기획 전에 읽는다
├── decisions/                결정 기록. 결정 하나 = 파일 하나
│   └── YYYY-MM-DD-주제.md
├── plans/                    기획. 기획 하나 = 폴더 하나
│   ├── YYYY-MM-주제/
│   │   ├── README.md         기획서(왜·무엇·범위·UI). 폴더의 입구
│   │   ├── flow.md           작동 플로우(필요할 때)
│   │   └── ...               화면 캡처, 평가 데이터 등 그 기획에만 쓰는 것
│   └── archive/              접었거나 제거한 기능
└── templates/                새 기획·결정 문서 틀
```

## 기획 목록

| 기획 | 상태 | 레포 |
|---|---|---|
| [도시뉴스 전면 개편](plans/2026-12-news-revamp/README.md) | v2 운영 중(2026-12-13 배포, 첫 발행 12/14). 고르는 기준·언론 기사·내용 보강 배포(2026-12-19, API#161·Front#100), 첫 글 12/20 확인 예정. 입찰에 낙찰 결과 배포(2026-12-19, API#163·Front#101). 나라장터 입찰 수집 배포(#155), 첫 수집 확인 중 | API, Front |
| [입찰·브리핑 RSS 피드(탭 밖 전달 수단)](plans/2026-12-delivery-channels/README.md) | 운영 중(2026-12-20 배포, 운영 확인 pass). 이메일·카톡·푸시는 하지 않기로 함. 4주 뒤 GA4 로 판정 | Front |
| [입찰 마감일 캘린더에 넣기](plans/2026-12-bid-calendar/README.md) | 운영 중(2026-12-20 배포, 운영 확인 pass). 브리핑 입찰 꼭지의 '캘린더에 넣기'(Google·ics). 수요는 추정, 4주 뒤 GA4 로 판정 | Front |
| [입찰 공고의 1차 제출 마감 받기](plans/2026-12-bid-deadline/README.md) | 1조각(API) 운영 중(2026-12-20 배포, 새 키 확인, 값은 아직 null). 마감 미정 공고의 PQ·실적·TP·자격등록 중 가장 이른 시각을 받아 둔다. 값이 차는지는 배포 7일 뒤 판정 | API |
| [지도 장소 검색: 지번 주소로 찾기](plans/2026-12-map-address-search/README.md) | 운영 중(Front#109 2026-12-20). 두 번째 검색 문제는 Front#112 로 고쳐 머지, 배포 뒤 운영 확인 대기. 주소 검색을 같이 부르고 결과·번호 핀을 누르면 캡처 범위를 잡음. 지번 검색 수요는 추정, 4주 뒤 GA4 로 판정 | Front |
| [템플릿 제작: 빠진 설정을 알림 하나로](plans/2026-12-template-missing-settings/README.md) | 운영 중(2026-12-20 배포, 운영 확인 pass). 검증 alert 여섯 개를 하나로 모으고 GA4 template_open·template_blocked 로 4주 뒤 판정 | Front |
| [슬랙 크루](plans/2026-12-slack-crew/README.md) | 시험 운영 중(2026-12-19) | 로컬 |
| [트래픽·수익화(한계 안에서)](plans/2026-12-growth/README.md) | 0번(검색 기본기) 운영 중(2026-12-13), 나머지 기획 | API, Front |
| [뉴스 밖 신규 기능 시장조사](plans/2026-12-feature-scan/reports/맵샷%20신규%20기능%20시장조사.md) | 조사 완료(2026-12-14). 질의·사업자등록 없이 0 좌표 표시 빼기 운영 중(Front#97). 1 길잡이 패널은 배포 후 접음. 4 캡처 마무리 표시는 만들기 전에 접음. 남은 후보 5→3, DXF·매스 접음 | Front |
| [공공 API 조합 고유 기능](plans/2026-12-feature-scan/reports/공공%20API%20조합%20고유%20기능.md) | 조사 완료(2026-12-15). 1순위: 나라장터 입찰에 낙찰·계약 결과 잇기, 2순위: 사전규격 '곧 나올 용역'. 결정 대기 | API·Front |
| [지도 밖 새로운 니즈](plans/2026-12-feature-scan/reports/지도%20밖%20새로운%20니즈.md) | 조사 완료(2026-12-15). 1순위: 도시계획 법령·조례 개정 브리핑 꼭지. 수요 근거 약함, 검색량 확인 필요. 결정 대기 | API·Front |
| [범위 공공자료 길잡이](plans/archive/2026-12-range-data-guide/README.md) | 접음 (2026-12-15, 캡처 방해·효과 없음, Front#99 되돌림) | Front |
| [도시뉴스 브리핑 후평가](plans/2026-12-news-eval/README.md) | 운영 중(2026-12-13 배포), 매일 Slack 요약 | API, admin |
| [도시뉴스 한 갈래로(보도자료를 브리핑에 합치기)](plans/2026-12-news-unify/README.md) | 운영 중(2026-12-07 배포), 첫 주 브리핑 확인 중 | API, Front |
| [도시소식 지도 레이어](plans/2026-11-city-news-map/README.md) · [2단계 보도자료 풀이](plans/2026-11-city-news-map/explainer.md) | 지도 레이어 운영 중. 풀이 글은 일원화로 생성 중단(기존 글은 지도에서만) | API, Front |
| [도시뉴스 AI 브리핑](plans/2026-06-news-ai-digest/README.md) | 운영 중 | API, Front |
| [지도 이미지 생성 방식 약관 검토](plans/2026-11-map-generation/reports/지도%20이미지%20생성%20약관%20검토.md) | 조사 완료(2026-11-25), 후속 미정 | - |
| [필지 정보 조회](plans/archive/2026-parcel-info/README.md) | 제거(2026-11) | API, Front |

## 결정 목록

| 날짜 | 결정 |
|---|---|
| 2026-12-19 | [API 는 새벽에 자동으로 배포한다](decisions/2026-12-19-night-deploy.md) |
| 2026-12-19 | [운영 환경변수는 GitHub 에 적고 배포할 때 서버 파일에 합친다](decisions/2026-12-19-env-from-github.md) |
| 2026-12-13 | [네이버 지도에는 재가공(합성·가공·내보내기) 기능을 붙이지 않는다(NCP 답변)](decisions/2026-12-13-naver-map-reprocessing.md) |
| 2026-12-13 | [규칙 중 기계로 잡을 수 있는 것은 lint·테스트·훅으로 강제한다](decisions/2026-12-13-agent-harness.md) |
| 2026-11-26 | [세 지도 회사의 출력 범위를 맞추고, 분홍 칸은 실제 출력 범위로 반듯하게 그린다](decisions/2026-11-26-capture-extent.md) |
| 2026-11-25 | [지도 SDK 리소스는 공식 로더로만, 지도 이미지 저장을 지시하지 않는다](decisions/2026-11-25-map-sdk-resources.md) |
| 2026-11-25 | [배포 중단은 이미지 먼저 받기로 줄이고, 무중단은 DB 이전 뒤에](decisions/2026-11-25-deploy-downtime.md) |
| 2026-11-25 | [Grafana 관련 설정과 의존성을 API 에서 뺀다](decisions/2026-11-25-remove-grafana.md) |
| 2026-11-25 | [점검 배너는 프론트 빌드 환경변수로 켠다](decisions/2026-11-25-maintenance-banner.md) |
| 2026-11-25 | [위치정보 규칙은 '사용자 위치'에만 적용한다](decisions/2026-11-25-location-rule-scope.md) |
| 2026-11-25 | [필지 정보 조회 기능을 제거한다](decisions/2026-11-25-remove-parcel.md) |
| 2026-11-25 | [기획·결정 문서를 이 레포로 모은다](decisions/2026-11-25-planning-repo.md) |

새 기획이나 결정을 추가하면 위 표에도 한 줄 넣는다.
