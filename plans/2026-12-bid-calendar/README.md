# 입찰 마감일을 내 캘린더에 넣기

> 상태: 운영 중(2026-12-20 배포, 운영 확인 pass). 4주 뒤 GA4 로 판정
> 시작: 2026-12-20 · 관련 레포: Front
> 관련 PR: Mapshot-Front#106 · mapshot-planning#40

## 왜 하나

도시뉴스 브리핑의 '이번 주 도시계획 용역 입찰' 꼭지는 마감일을 글자로만 보여 준다(`Mapshot-Front:src/components/news/NewsBriefV2.vue` 입찰 줄). 공고를 본 사람이 마감을 챙기려면 손으로 옮겨 적어야 한다.

- 조달청 나라장터 앱은 "찜한공고와 어플리케이션 스케줄러를 연동하여 스마트폰에서 공고일정 확인"을 제공한다(https://apps.apple.com/kr/app/id805910366, 2026-12-20 열람). 앱 설치·로그인이 필요하다.
- 입찰 알림은 돈을 내고 받는 정보다(크몽 39,000원부터, `plans/2026-12-delivery-channels`).
- 맵샷 사용자가 마감일을 캘린더로 옮긴다는 직접 근거(글·설문)는 찾지 못했다. 추정이다. 그래서 아래 숫자로 잰다.

## 무엇을 만드나 (첫 조각)

- 브리핑 입찰 꼭지에서 마감 전 공고마다 작은 글자 버튼 '캘린더에 넣기'. 누르면 'Google 캘린더'와 '.ics 파일(아웃룩·애플)'이 나온다.
  - Google: `https://calendar.google.com/calendar/render?action=TEMPLATE&text=…&dates=…&ctz=Asia/Seoul&details=…`
  - .ics: 브라우저에서 Blob 으로 만든다. VALARM 은 마감 기준 하루 전(`TRIGGER;RELATED=END:-P1D`. 기본값은 일정 시작 기준이라 마감 25시간 전에 울린다).
- 일정
  - 제목 "[입찰 마감] 공고명"
  - 시각: 마감 1시간 전 ~ 마감(서울 시각). closeAt 은 브리핑 JSON 의 "YYYY-MM-DD HH:mm"(서울 시각)이다.
  - **함정: 일정 시각은 closeAt 문자열의 숫자를 그대로 쓴다.** `naraBid.js` 의 `parseTime` 은 `new Date(y,m,d,h,mi)` 로 브라우저 시간대 기준 Date 를 만든다. 여기서 `toISOString()` 이나 `getHours()` 로 일정 값을 뽑으면 서울이 아닌 기기에서 마감이 몇 시간 밀린다. `parseTime` 은 '마감 전인가' 판정에만 쓴다.
  - 설명: 수요기관, 추정가격, 공고번호·차수, 나라장터 원문 링크, "정정·연기로 마감이 바뀔 수 있어요. 원문에서 확인하세요", `https://kmapshot.com/bids?utm_source=calendar`
- 공고번호·차수는 url 의 `bidPbancNo`·`bidPbancOrd` 쿼리에서 읽는다. brief.bids 항목에는 bidNo 키가 없다(운영 `/news/321` GET, 2026-12-20). 못 읽으면 설명에서 그 줄만 뺀다.
- 계산은 `src/assets/js/bidCalendar.js` 의 순수 함수에 둔다: Google 링크 만들기, ics 문자열(`UID`·`DTSTAMP`·`DTSTART`·`DTEND`·`SUMMARY`·`DESCRIPTION`·`VALARM`, 줄끝 CRLF), ics 글자 이스케이프, 75바이트 줄 접기(UTF-8 바이트 기준, 한글 중간에서 자르지 않는다), KST→UTC 변환.
  - Google: `dates` 는 Z 없이 `YYYYMMDDTHHmmss`(서울 시각 숫자 그대로) + `ctz=Asia/Seoul`.
  - ics: 마감에서 9시간을 뺀 UTC(`…Z`)로 쓴다. `UID` 는 `공고번호-차수@kmapshot.com`(못 읽으면 url 해시).
- 마감이 지난 공고, 낙찰 결과 줄에는 버튼을 두지 않는다.

**다음 조각:** `/bids` 화면 같은 버튼, 다가오는 일정(공청회·전시)에 같은 버튼.

## 한계 점검

- 지도 이미지·좌표: 해당 없음. 지도 화면을 건드리지 않는다.
- 외부 데이터: 이미 공개한 나라장터 공고 값을 사용자 브라우저에서 일정 형식으로 바꿀 뿐이다. 새 수집 없음.
- 서버·비용: 없음. Pages 함수·API 변경 없음.
- LLM: 없음.
- 개인정보: 받는 정보 없음. 캘린더 저장은 사용자 계정 안에서 사용자가 한다.
- 광고: 버튼 옆에 광고를 두지 않는다(파일 다운로드 옆 광고 금지, `architecture/constraints.md` 4번).
- 바깥 사이트로 보내기(`architecture/constraints.md` 11번): 링크 모음이 아니라 사용자 캘린더에 일정을 만들어 주는 것이다. Google 링크는 실제로 일정 저장까지 따라가 본다(QA).

## 범위

- 이번에 하는 것: 위 첫 조각(Front PR 하나).
- 이번에 안 하는 것: `/bids` 화면, 다가오는 일정 버튼, 구독형 캘린더 피드(webcal, 서버 함수·상시 호출), 알림 발송, API 변경, 정정·연기된 마감 반영.

## 결정

- ics 시각은 UTC(`Z`)로 정한다. VTIMEZONE 없이 `TZID=Asia/Seoul` 만 쓰면 RFC 5545 위반이라 Outlook 등에서 시각이 틀리거나 가져오기가 실패할 수 있다.
- 아이폰 Safari 에서 Blob .ics 가 '캘린더에 추가'로 열리지 않으면 ics 는 빼고 Google 링크만 둔다.
- 버린 것: 구독형 webcal 피드(서버 함수가 늘고 RSS 와 겹친다), 공고마다 알림 발송(개인정보·비용, `plans/2026-12-delivery-channels`).
- 버튼은 마감 전이고 낙찰 결과 줄이 없는 공고에만 둔다. '마감 전' 판정도 서울 시각 기준(`wallMs`)으로 한다. 기존 `closed(b)` 는 기기 시간대 기준이라 쓰지 않았다.
- 정정·연기는 일정 설명의 '원문에서 확인하세요' 문구로 처리한다.

## 잘됐는지 볼 숫자

- GA4 이벤트 `bid_calendar_add`(`method`: google|ics, `bid_no`). 공고번호는 공개 정보다. GA4 는 수집 중이다(`plans/2026-12-delivery-channels`).
- GA4 `utm_source=calendar` 세션(일정 설명의 링크로 돌아온 방문).
- 멈추는 기준: 공개 4주 뒤 이벤트가 0에 가까우면 버튼을 뺀다. 목표 숫자는 근거가 없어 정하지 않는다.

## QA 순서

0. 시간대: `TZ=UTC` 와 `TZ=Asia/Seoul` 두 환경에서 같은 closeAt 으로 만든 Google 링크·ics 값이 같다(테스트 함수에서도 확인). 한글 제목이 긴 공고로 75바이트 줄 접기가 글자 중간에서 안 잘리는지.
1. 입찰이 실린 최신 브리핑에서 Google 을 누른다. 제목·KST 시각·원문 링크를 본다.
2. ics 를 macOS 캘린더와 아이폰 Safari 에서 연다. 시각과 하루 전 알림을 본다.
3. 마감이 지난 공고에 버튼이 없는지 본다.
4. 누를 때 GA4 collect 요청이 나가는지 본다.
5. 375px 화면에서 줄이 넘치지 않는지 본다.

## 확인할 것 / 남은 일

- [x] 시간대·자정 넘김·75바이트 줄 접기·이스케이프: 순수 함수를 `TZ=UTC`·`Asia/Seoul`·`America/Los_Angeles` 에서 돌려 같은 값(Front 에 테스트 러너가 없어 node 스크립트로 확인)

- [ ] 아이폰 Safari 에서 Blob .ics 처리(위 결정)
- [ ] 고치기 후보: 정정 공고로 마감일이 바뀔 때 차수가 오르는지 확인 못 함. `Mapshot-API:NaraBidCollectService` 는 같은 공고번호·차수면 건너뛰어, 차수가 그대로면 `closeAt` 이 옛 날짜로 남는다. 조달청 '입찰공고연기정보'(data.go.kr 15174480)에 변경 전후 마감일시가 따로 있다
- [ ] 4주 뒤 멈추는 기준 판정
