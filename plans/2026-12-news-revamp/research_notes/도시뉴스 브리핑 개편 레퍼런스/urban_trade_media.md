# 도시·부동산·건설 전문 매체의 뉴스 구성 방식과 한국 공공데이터로 만들 수 있는 것

조사일: 2026-12-13. 도구 호출 약 15회로 끝냈다. 일부 매체(The Real Deal 기사 본문 403, Planning Resource, Bisnow, CityLab, Next City, Streetsblog, Governing, Route Fifty, ENR, Infrastructure Investor, ULI, RTPI, Dezeen/ArchDaily)는 직접 확인하지 못했다. 이 매체들은 Gaps 절에 적었다.

## 1. 해외 전문 매체는 어떤 형식과 고정 꼭지를 쓰나

### Takeaway
확인된 매체들은 모두 **고정 꼭지 이름을 붙인 형식**(Punch List, Tracker, 날짜별 Top deals, Q&A, Opinion, Deep Dive)과 **사람이 고른 요약**으로 매일 분량을 맞춘다. 실무자용 가치는 "건마다 장소+행위+금액"이 붙은 항목과 계속 갱신되는 추적 페이지에서 나온다. 범주로 묶어 채운 다이제스트에서 나오지 않는다.

### Cited Findings
- **Planetizen**: 이메일 'Planetizen Newswire'는 주 2회(월·목) 발송한다. 인기 기사, 최근 도시계획 채용, 교육 행사·RFP·학회·공모 공지, 가장 많이 읽힌 새 기사로 구성된다. 채용만 담은 'Jobswire'는 매주 화요일 따로 보낸다 — [Planetizen newswire](https://planetizen.com/newswire)
- Planetizen 사이트의 뉴스피드는 웹 기사를 모아 편집팀 전문가가 **매일 골라 요약해 올린다**(selected, summarized and shared daily). 독자 기사 추천과 'Planetizen Correspondent' 제도가 있다 — [Write for Planetizen](https://www.planetizen.com/Write-for-Planetizen)
- Planetizen은 플래너 15,000명 이상이 Newswire를 본다고 밝힌다(자체 주장이며 측정 시점은 적혀 있지 않음) — [Planetizen newswire](https://planetizen.com/newswire)
- **Smart Cities Dive(Industry Dive)**: 무료 뉴스레터 이름은 'Daily Dive', 소개 문구는 "Your daily briefing on smart cities news"다 — [signup](https://www.smartcitiesdive.com/signup/scd). 바쁜 실무자에게 업계를 빠르게 보여 주는 것이 목적이라고 소개된다 — [Muck Rack](https://muckrack.com/media-outlet/smartcitiesdive)
- Smart Cities Dive 뉴스 페이지(2026-12 확인)의 기사 유형 표시는 Opinion, Q&A, Column, **Tracker**다. 'Air taxis and urban air mobility: The latest developments'는 계속 갱신되는 Tracker 기사다(Updated Dec. 8, 2026). 법 개정 기사 제목은 "Here's what it means for cities" 같은 '누구에게 무엇이 바뀌나' 꼴이다. 고정 섹션으로 Top stories, The Latest, Most Popular, What We're Reading(외부 기사 링크)이 있다 — [Smart Cities Dive news](https://www.smartcitiesdive.com/news/)
- **Construction Dive**(2026-12 확인): 기사 유형 표시는 Deep Dive, Q&A, Opinion이고, 고정 칼럼으로 **'Punch List'**가 있다. 이 칼럼은 제목 하나에 프로젝트 소식 두 건을 묶는다. 예: "Punch List: $573M Texas hospital hits halfway mark, Jacobs wins $372M Oregon water facility". 사업 기사 제목에는 금액(\$1.5B, \$745M 등), 지역(West Virginia, Texas, Oregon), 행위 동사(pauses, wins, tops out, breaks ground)가 자주 들어간다. 경제 꼭지는 Dodge Momentum Index 같은 정기 지표를 인용한다 — [Construction Dive](https://www.constructiondive.com/)
- **The Real Deal**: 2025년에는 "New York top real estate deals [요일, 날짜]" 형식으로 **그날의 최대 거래를 매일** 정리했다(예: 2025-07-03, 2025-08-11, 2025-11-12판). 부속 데이터 상품인 TRData 'Deal Sheet'는 주간으로 갱신한다(2017년 기사). 전주 상위 오피스·리테일 임대 거래를 담은 주간 메일이 있다. 연말에는 "NYC's 20 largest commercial deals"를 시 등기 기록에서 뽑는다 — [TRD 2025-11-12](https://therealdeal.com/new-york/2025/11/13/new-york-top-real-estate-deals-wednesday-nov-12-2025), [Deal Sheet weekly](https://therealdeal.com/2017/12/20/real-estate-vets-trdatas-deal-sheet-is-now-updated-weekly), [20 largest 2021](https://therealdeal.com/2022/03/18/nycs-20-largest-commercial-deals-of-2021/). (기사 본문은 403이라 항목별 필드는 확인하지 못함)
- 예전 TRD 'Top agents of the week'는 **시에 신고된 거래 가운데 가격순**으로 번호를 매겼고, 데이터 출처(StreetEasy, TRD)를 밝혔다 — [TRD top sales agents](https://therealdeal.com/new-york/2010/07/02/top-sales-agents-of-the-week-41/)
- **Bisnow**: 'This Week's NY Deal Sheet'라는 주간 거래 모음 꼭지를 둔다 — [Bisnow deal sheet](https://www.bisnow.com/news/new-york/deal-sheet/this-weeks-ny-deal-sheet-95877)
- **UK Planning Resource(Haymarket)**: 유료 구독(1년 £555, 법인 £1,995/년)이다. 매달 planning appeals·legal casebook 보고서, 다가올 정책 변경 미리보기, 주요 항소·법원 결정 요약을 판다 — [Haymarket shop](https://shop.haymarket.com/PLW/PLTSUBPAGE/), [Corporate](https://shop.haymarket.com/Public-Sector/Planning-Resource-Corporate-Package)
- UK에서 신청 건 추적은 지자체(신청 접수→결정 단계, 이메일·문자 알림)와 상용 도구(PlanPulse: 356개 council의 신청 건을 평일마다 다시 확인)가 맡는다 — [Tewkesbury](https://tewkesbury.gov.uk/keeping-track-of-planning-applications), [PlanPulse](https://www.softwareadvice.com.au/software/781245/PlanPulse), [UK planning data](https://design.planning.data.gov.uk/planning-consideration/planning-applications-decisions)
- **APA Planning 매거진**은 계간(인쇄) + 온라인이다. APA는 회원 90% 이상이 매거진을 회원 혜택으로 가치 있게 본다고 광고한다(방법론 미공개, 광고용 자체 주장) — [About Planning](https://planning.org/planning/about/), [Advertise With APA](https://w1.planning.org/advertise/)

### Inferences
- 유료 수준 형식의 공통점은 세 가지다. (1) 고정 이름이 붙은 반복 꼭지(Punch List, Deal Sheet, Tracker), (2) 순위·금액 기준이 공개된 목록(공공 기록에서 뽑고 출처를 밝힘), (3) 해설 제목은 "X 법 통과 — 도시에 무엇이 바뀌나" 꼴. 맵샷의 "범주별 버킷 + 채움말"은 이 셋이 다 빠져 있다.
- 분량을 맞추는 방식: Industry Dive와 TRD는 **목록형 꼭지**(그날 상위 N건, 주간 Deal Sheet)로 뉴스가 적은 날을 버티고, 해설·Deep Dive는 주 단위로 돈다. Planetizen은 이메일 빈도를 주 2회로 낮추고, 채용·행사·RFP 같은 **구조화된 공지**로 분량을 채운다. 맵샷도 "뉴스가 적은 날 = 고시·입찰 목록이 그날 분량을 받친다"로 설계할 수 있다.
- Tracker(갱신되는 단일 페이지)는 매일 쓰지 않아도 SEO·재방문 자산이 된다. 맵샷이라면 "○○ 사업 진행 추적"으로 옮길 수 있다.

### Gaps
- Bloomberg CityLab, Next City, Streetsblog, Governing, Route Fifty, The Real Deal 기사 본문, Commercial Observer, ENR(Top 400 등 순위표), Infrastructure Investor, ULI Urban Land, RTPI The Planner, Dezeen/ArchDaily는 이번에 직접 확인하지 못했다(호출 한도). 형식은 확인 필요.
- Industry Dive 'Dive Brief'의 내부 구조(요약 불릿 + 'Dive Insight' 해설로 알려져 있음)는 이번에 1차 자료로 확인하지 못했다(확인 필요). 2026-12 시점 메인 페이지에는 'Dive Brief' 표시가 보이지 않았다.
- Planning Resource에 '신청 건 추적기' 상품이 있는지는 확인하지 못했다. 구독 페이지에는 항소·판례 요약만 나온다.

## 2. 실무자가 반복해서 보는 꼭지 (사업 추적, 심의 결과, 공청회, 입찰, 정책 해설, 차트·지도)

### Takeaway
해외에서 확인된 반복 꼭지는 사업 추적(Tracker/Punch List), 거래·결정 목록(Deal Sheet, 판례·항소 요약), 채용·RFP·행사 공지, 정책 변경 미리보기다. 한국에서는 같은 재료가 **이미 공공 게시판에 흩어져 있다**(정비사업 입찰 게시판, 토지이음 고시, 서울시 도계위 결과). 이를 날짜·지역별로 묶어 주는 매체는 확인되지 않았다.

### Cited Findings
- Planning Resource는 "미리보기(upcoming policy changes)"와 "결정 요약(appeal and court decisions)"을 유료로 판다 — [Haymarket shop](https://shop.haymarket.com/PLW/PLTSUBPAGE/)
- Planetizen Newswire는 RFP·공모·채용을 뉴스와 같은 메일에 고정으로 넣는다 — [Planetizen newswire](https://planetizen.com/newswire)
- 서울 정비사업 정보몽땅 입찰공고 게시판(cleanup.seoul.go.kr)은 시공자 선정 입찰과 설계·법무·PM 용역 입찰을 한곳에 올린다. 예: '여의도화랑아파트 소규모재건축사업 시공자 선정 입찰 공고', 2026-07-24 게시. 2026-07에는 은마아파트 조합의 용역 입찰 여러 건이 보인다 — [cleanup 입찰공고](https://cleanup.seoul.go.kr/assc/bidpblanc/lscr.do?cpage=1)
- 정비사업 정보공개 사이트는 기본계획 수립부터 이전고시·조합청산까지 **진행 단계별** 공개자료 현황을 보여 준다 — [cleanup open data](https://cleanup.seoul.go.kr/cleanup/bbs/lscrOpenDataList.do)
- 건설 언론은 이 게시판 정보를 "이달 시공사 선정 단지" 기사로 만든다(2023-09). 2026-01 기사는 서울 시공사 선정 예정 사업비를 약 80조원으로 추정했다 — [CEO스코어데일리 2023-09](https://ceoscoredaily.com/page/view/2023091915491743562), [다음/2026-01-23](https://v.daum.net/v/20260123063354966)
- 서울시 도시계획위원회 심의 결과는 서울시 누리집(news.seoul.go.kr/citybuild)에 회차별로 올라온다(검색된 목록은 2013~2016). 회의록 열람은 심의 종료 후 일반 안건 30일, 보류 안건 6개월 뒤부터 가능했다(당시 조례 기준) — [서울시 주택분야 누리집](https://news.seoul.go.kr/citybuild/archives/14399), [심의결과 태그](https://news.seoul.go.kr/citybuild/archives/tag/%EC%8B%AC%EC%9D%98%EA%B2%B0%EA%B3%BC)

### Inferences
- 맵샷 사용자(도시계획 실무자·학생)에게 가장 값어치 있는 반복 꼭지 후보는 셋이다. ① **오늘의 고시**(시군구별 도시관리계획 결정·지구단위계획 등) ② **도시계획 용역 입찰**(나라장터 용역 중 '도시계획/지구단위/정비계획' 키워드) ③ **정비사업 단계 변화**(조합설립→사업시행→관리처분→착공). 셋 모두 공공 데이터라 저작권 문제가 없고, 시군구 코드로 맵샷 지도 캡처와 엮을 수 있다.
- 정책 해설은 국토부 보도자료 전문(공공누리 1유형)을 재료로 "누구에게 무엇이 바뀌나" 형식으로 쓸 수 있다. 네이버 뉴스는 스니펫뿐이라 해설의 원재료로 부족하다. "다른 매체 반응" 링크 꼭지(Industry Dive의 What We're Reading에 해당)로만 쓰는 편이 맞다.

### Gaps
- 공청회·주민설명회 일정을 모은 공공 피드는 찾지 못했다. 열람공고는 지자체 고시·공고에 섞여 있을 것으로 보이나 확인 필요.
- 2017년 이후 서울시 도계위 결과가 어디에 어떤 형식으로 공개되는지(보도자료인지, 별도 게시판인지)는 확인 필요.

## 3. 한국 쪽 대응 매체와 공공데이터 피드(접근 방식·라이선스)

### Takeaway
날짜가 붙은 구조화 이벤트를 바로 받을 수 있는 경로는 셋이 확인됐다. **나라장터 입찰공고정보서비스**(실시간 API, 자동승인, 이용허락 제한 없음 — 확인됨), **토지이음 고시목록**(CSV, **연 1회 갱신**이라 매일 쓰기 어려움), **서울 도시정비사업 통계**(분기 xlsx). 매일 쓸 고시는 eum.go.kr 게시판을 직접 읽어야 할 가능성이 크다(약관·크롤링 허용 여부 확인 필요).

### Cited Findings
- **나라장터 입찰공고정보서비스**(조달청, `apis.data.go.kr/1230000/ad/BidPublicInfoService02`). REST(JSON/XML), 실시간 갱신이다. 개발·운영 계정 모두 **자동승인**, 무료, 이용허락범위 제한 없음이다. 개발 계정은 1,000건(일일 한도로 보임)이다. 업무구분(물품/용역/공사/외자)별로 오퍼레이션이 나뉜다. 공고일시(inqryDiv=1) 또는 공고번호로 조회한다. **2026-11-10부터 모든 오퍼레이션의 조회 기간이 1개월에서 7일로 줄었다.** 용역 오퍼레이션 이름과 응답 필드는 참고문서(docx)에만 있어 확인하지 못했다 — [data.go.kr 15129394](https://www.data.go.kr/en/data/15129394/openapi.do)
- 조달청 조달정보 오픈API는 포털 회원가입 후 활용신청을 하면 바로 쓸 수 있다고 보도됐다(기사 날짜 확인 필요) — [보안뉴스](https://m.boannews.com/html/detail.html?idx=53222)
- **국토교통부_토지이음_고시목록**(도시정책과): CSV이고 열은 고시번호, 고시일, 접속링크주소, 고시명 4개다. **갱신 주기 연간**, 등록 2026-06-24, 수정 2026-06-30이다. 이용허락범위 제한 없음, 무료다. 공공누리 유형은 적혀 있지 않다. 근거법은 토지이용규제기본법 제8조제9항, 국토계획법 제31·32조다. 고시 유형 구분 열과 시군구 코드 열은 **없다** — [data.go.kr 15083101](https://www.data.go.kr/data/15083101/fileData.do?format=md). (검색 요약에는 "오픈API로 자동변환 제공"이라고 나왔으나, 상세 페이지 읽기에서는 언급이 없었다. 확인 필요)
- 토지이음 고시정보 게시판 원문은 eum.go.kr에서 페이지 단위로 볼 수 있다(pageNo가 46,000을 넘음) — [eum 고시목록](https://www.eum.go.kr/web/gs/gv/gvGosiList.jsp?pageNo=4061)
- **서울특별시 도시정비사업 통계**(열린데이터광장 OA-22856, 주택실 부동산정책개발센터): 구역별 추진단계·지정일·현황을 담은 xlsx다. **분기 갱신**이며 최신은 2026-09-10(2026년 6월 기준 파일)이다. 이용허락범위 제한 없음, 공공누리 유형은 적혀 있지 않다. "참고용, 실제와 차이 가능"이라는 안내가 붙어 있다 — [data.seoul OA-22856](https://data.seoul.go.kr/dataList/OA-22856/F/1/datasetView.do)
- 서울시 재개발·재건축 정비사업 현황(OA-2253, 원본 시스템 정보몽땅)은 **종료된 데이터셋**으로 나온다 — [data.seoul OA-2253](https://data.seoul.go.kr/dataList/OA-2253/S/1/datasetView.do)
- 국토부 전국 도시정비사업 구역 데이터에는 현 사업 추진단계와 공급 예정 세대수 항목이 있다(검색 요약 기준, 상세는 확인 필요) — [data.go.kr 15150142](https://www.data.go.kr/data/15150142/fileData.do)
- **국토연구원 국토정책Brief**: 연구 핵심과 정책제안을 압축한 간행물이다. 첫 장에 번호 매긴 요약(진단·정책 방향)이 있고, 이어 '주요 내용'과 '정책방안'이 나온다. 제1061호(2026-05-04, AI 도시 정책)까지 확인했다 — [국토정책Brief 1061호 PDF](https://smartcity.go.kr/wp-content/uploads/2026/05/국토정책Brief-1061호-1.pdf). 공공데이터포털에 국토정책브리프 목록 데이터가 있다 — [data.go.kr catalog 15086779](https://www.data.go.kr/catalog/15086779/fileData.json)

### Inferences
- 우선순위 판단: **나라장터 용역 입찰**이 가장 바로 만들 수 있다(실시간·자동승인·제한 없음). 다만 7일 조회창 제한이 생겼으니 매일 수집해 자체 DB에 쌓아야 한다. "이번 주 도시계획 용역 입찰 N건(추정가격·수요기관·마감일)"을 TRD Deal Sheet 꼴로 만들 수 있다.
- 토지이음 고시목록 CSV는 연 1회라 '오늘의 고시'에는 못 쓴다. 과거 고시를 소급해 쌓는 데에만 쓸 수 있다. 매일 쓰려면 eum.go.kr 게시판을 수집해야 하는데, 이용약관과 robots 확인이 먼저다(`architecture/constraints.md` 대상).
- 정비사업 단계 추적은 분기 xlsx로 "분기별 단계 변화 리포트"는 가능하다. 매일 단위 변화는 정보몽땅 게시판에만 있고 구조화 피드는 확인되지 않았다.
- 한국 매체 지형(국토일보, 건설경제, 하우징헤럴드, 땅집고 등)은 이번에 1차 자료로 확인하지 못했다. 다만 검색 결과로 볼 때, 정비사업 입찰 게시판을 "이달 시공사 선정" 기사로 바꾸는 일은 건설 언론이 이미 하고 있다. 반면 **도시계획 용역 입찰·고시를 시군구별로 매일 정리하는 매체는 확인되지 않았다**(빈자리로 추정, 확인 필요).

### Gaps
- 국토일보·건설경제·하우징헤럴드·땅집고·서울연구원·LH/SH·학회 '도시정보' 잡지의 고정 꼭지는 확인하지 못했다(호출 한도).
- 국토이슈리포트 형식은 검색되지 않았다.
- 나라장터 용역 오퍼레이션 이름(예: 용역 입찰공고 목록 조회)과 추정가격 필드 유무는 참고 docx를 봐야 한다. 확인 필요.
- 서울 열린데이터광장의 도계위 심의결과 데이터셋 존재 여부는 확인 필요.
- eum.go.kr 고시 게시판의 이용약관(자동수집 허용 여부)은 확인 필요.
- 위 데이터셋들은 "이용허락범위 제한 없음"으로 표시돼 있으나, **공공누리 유형 표기는 없었다**. 상업적 재배포 근거는 이 표기로 충분해 보이나, 확인 필요로 둔다.

## 4. 제목 쓰는 법과 매일 분량 맞추기

### Takeaway
사업·거래 기사 제목은 **[장소] + [주체] + [행위 동사] + [금액/규모]**가 기본이다. 하루 분량은 "날짜가 붙은 상위 N건 목록"과 "고정 칼럼"으로 맞춘다.

### Cited Findings
- Construction Dive 제목 예: "Nscale pauses $69B West Virginia project", "$573M Texas hospital hits halfway mark", "Jacobs wins $372M Oregon water facility". 동사는 pauses / hits / wins / tops out / breaks ground — [Construction Dive](https://www.constructiondive.com/)
- 법·정책 제목은 결과 + 영향 대상 꼴이다: "Sweeping BAAJA permitting bill is now law. Here's what it means for cities." 사후 평가 제목도 있다: "Lead pipe replacement projects received $15B in IIJA funding. What did that accomplish?" — [Smart Cities Dive news](https://www.smartcitiesdive.com/news/)
- 날짜 고정 제목: "New York top real estate deals Wednesday, Nov. 12, 2025" — [TRD](https://therealdeal.com/new-york/2025/11/13/new-york-top-real-estate-deals-wednesday-nov-12-2025)
- 설문 기사 제목에는 출처를 꼬리표로 단다: "...but informal use is common: survey" — [Smart Cities Dive news](https://www.smartcitiesdive.com/news/)

### Inferences
- 맵샷 한국어 제목 틀 예시: "성남시, 분당 ○○지구 지구단위계획 변경 고시(면적 ○㎡)", "○○구청, 도시재생 활성화계획 용역 입찰(추정 ○억, 마감 12/20)". 숫자는 고시·입찰 원문에서만 가져오고 추정하지 않는다.
- 분량 일관성: "오늘 고시 N건 / 이번 주 용역 입찰 N건 / 국토부 발표 해설 1건 / 다른 매체 반응 링크 3~5건"처럼 꼭지마다 분량을 정한다. 뉴스가 적은 날에 채움말을 쓰지 않는다. 0건인 꼭지는 "오늘 0건"으로 표시한다(추정 — Industry Dive·TRD가 0건을 어떻게 표시하는지는 확인 못 함).

### Gaps
- 매체들이 하루 몇 건을 내는지(정량)는 확인하지 못했다.

## 5. 플래너가 매일 무엇을 왜 읽는가 (설문·인터뷰)

### Takeaway
플래너의 정보 습관을 직접 잰 공개 설문은 찾지 못했다. 찾은 것은 매체 자체 주장과 지역 지부의 소규모 열독 조사뿐이다.

### Cited Findings
- APA: 회원 90% 이상이 Planning 매거진을 가치 있게 본다. 회원 설문에서 Interact(APA 소식 뉴스레터)가 APA 소식을 접하는 선호 경로로 나왔다. 둘 다 광고 페이지에 나온 자체 주장이고 방법론은 없다 — [Advertise With APA](https://w1.planning.org/advertise/)
- APA California Northern News 조사(2020-01 발표): 응답자 235명 중 94%가 2019년에 Northern News를 읽었다. 소규모 자기선택 표본이다 — [norcalapa 2020](https://norcalapa.org/2020/01/here-are-the-northern-news-survey-results/)
- APA 2025 급여 설문(응답 6,700명 이상)은 보수·근무 조건만 다루고 매체 이용은 다루지 않는다 — [APA 2025 salary](https://planning.org/salary/2025/)
- Planetizen은 15,000명 이상이 Newswire를 본다고 주장한다(자체 수치) — [Planetizen newswire](https://planetizen.com/newswire)

### Inferences
- 근거가 약하므로 "플래너는 X를 원한다"를 설문 근거로 주장하지 말 것. 맵샷이 직접 확인하는 편이 낫다(구독자 5~10명 짧은 인터뷰, 꼭지별 클릭률).
- 매체들이 파는 것(채용, RFP, 판례·결정 요약, 정책 미리보기)이 곧 실무자가 돈을 내는 항목이라는 간접 신호로는 쓸 수 있다.

### Gaps
- APA·RTPI의 매체 이용 설문, 한국 도시계획 실무자 대상 조사는 찾지 못했다. RTPI 쪽은 검색하지 못했다(확인 필요).
