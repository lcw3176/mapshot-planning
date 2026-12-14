# 토지·용도지역·도시계획 규제·대지분석 도구의 AI 기능과 맵샷 적용 가능성

> 조사일 2026-12-14. 웹 검색 15회 안팎(검색 요약 + 원문 일부 열람). 가격·출시일은 출처에 적힌 날짜 기준이다.
> 검색 요약만 보고 원문을 열지 못한 항목은 그렇다고 적었다. 확인하지 못한 내용은 `확인 필요`.
> 맵샷 제약은 `architecture/constraints.md`(2026-12-13) 기준: Gemini(생성은 유료, 무료 티어는 공개 콘텐츠만), LLM 호출은 묶고 상한, 사용자 위치를 로그·응답에 남기지 않음, 지도 이미지 서버 처리 불가, 작은 서버, 인프라 비용 추가는 승인 필요, 파트타임 개발자 1명.

## 1. 용도지역·규제 Q&A ("이 땅에 뭘 지을 수 있나")

### Takeaway
국내에서도 2026년에 "주소 입력 → 지을 수 있는 용도·규모 + 자연어 추가 질문" 서비스가 여러 개 나왔다(랜드북 AI 채팅, 스페이스클라우드 '머대노', 비드래프트 '빌딩', 정부 'AI 인허가 사전진단'은 2027-01 시범). 정확도가 괜찮은 곳은 모두 **규칙 엔진·구조화 데이터가 숫자를 정하고, LLM 은 설명과 추가 질문만** 맡는 구조이며, 전부 "법적 효력 없음, 조례·지자체 확인" 면책을 단다.

### Cited Findings
**국내**
- 랜드북(스페이스워크): 지도에 표시된 지구단위계획을 읽어 숫자와 근거를 함께 답하는 AI 채팅, 결정도 규칙(건축한계선·보행통로 등)을 필지 단위로 풀어 설명, 확정 조건으로 세대수·연면적 추정과 3D 배치, 계산 수치를 고시 원문 해당 쪽에 링크. 관련 상품 PlanReviewer(건축법 적합성 AI 검토), ArchiBench(도면→BIM), LBDeveloper(정비사업 사업성). 요금(월/1인, VAT 별도, 2026-12-14 열람): Free 0원 / Plus 89,000원 / Pro 259,000원 / Enterprise 389,000원(5계정·6개월 이상). 페이지에 AI 정확도 면책 문구는 보이지 않았다 — [랜드북](https://www.landbook.net/)
- 스페이스클라우드건축사사무소 '머대노(내 땅에 머대노)', 2026-09-30 부산 강서구 시범: 주소를 넣으면 **규칙 엔진**이 법령·조례(부산 도시계획 조례, 주차·조경 기준 등)로 허용 용도와 대략 규모를 판정, 용도지역×세부용도 약 2,882개 기본 시나리오, 강서구 지구단위계획 지침 구조화. AI 지식그래프는 규칙 엔진 결과와 인용 조항을 바탕으로 추가 질문에 답하고, 확인 못 한 질문은 건축사 상담으로 넘김. 가격은 기사에 없음 — [머니투데이 2026-09-30](https://www.mt.co.kr/tech/2026/09/30/2026093008555278385)
- 비드래프트 'Building(빌딩)', 2026-07-10 보도, 오픈 리서치 프리뷰 **무료**: 자체 모델(Darwin-398B). 지번 입력 → 브이월드 공공데이터로 용도지역·대지면적·공시지가를 가져와 건폐율·용적률 상한 안에서 3D 매스, 정북일조 사선, 건축법 간이검토(채광·환기·최저주거기준), 소방·피난, BF, 6층 이상 스프링클러·승강기 등 체크리스트. "개념 참고용, 법적 효력 없음, 지자체 조례 확인" 명시 — [다음/지디넷 2026-07-10](https://v.daum.net/v/20260710154951387)
- 정부 'AI 기반 토지개발 통합인허가 사전진단'(과기정통부·국토부, 'AI for People' 10대 과제): 비아이매트릭스 주관, 웨이버스·아이씨티웨이 참여. 일상어 질문 → 여러 AI 에이전트를 오케스트레이터가 조정해 개발 인허가 가능성 사전진단. 2026-04 개발 착수, **2027-01 지자체 5곳 시범, 2027-06부터 18곳 확대**, 2027-12 완료 목표. 토지개발에는 200여 개 법률과 조례가 걸림. 국토부는 "최종 허가 아님, 계약 전 지자체 창구 확인" 안내. 법무법인 세종 분석: 진단과 실제 허가가 다를 때 이용자 보호 범위·책임 주체가 미정, 법령·조례 최신성 유지가 핵심 리스크 — [법률신문 2026-11-12](https://www.lawtimes.co.kr/news/articleViewAmp.html?idxno=229280); [SBS Biz](https://biz.sbs.co.kr/amp/article/20000314650)
- 법제처 생성형 AI 법령검색: 2025-08 간담회에서 법령 특화 sLLM + RAG 도입, 환각 최소화 목표. 2026년 예산 33억 원, 국가법령정보센터 대국민 서비스는 **2027년 목표**(개통 시점을 2027-07로 쓴 보도와 착수 시점을 2026-06으로 쓴 보도가 섞여 있음 — 확인 필요). 별도로 공무원용 'AI 법령 비서' 시범(보도상 2026-07-14) — [SBS Biz](https://biz.sbs.co.kr/amp/article/20000319171); [korea.kr](https://www.korea.kr/multi/visualNewsView.do?newsId=148956776); [한국경제 2026-07-24](https://www.hankyung.com/article/2026072450111) (검색 요약 기준, 원문 미열람)
- 엘리펀트, 하우빌드, LH AI 서비스: 이번 검색에서 AI 규제 Q&A 관련 자료를 찾지 못함 — 확인 필요.

**해외**
- Archistar(호주): 'eCheck' → 'AI PreCheck'로 이름 변경. 정부(인허가 기관)용은 공개 가격 없이 견적, 12개월 연간 계약(Surrey 3년 계약). 미국 오스틴시는 2024-08 계약 승인, 2025-09-30 신속 주거 신청자 대상 공식 개시. 개인용 부지 탐색 플랫폼은 Free/Basic 등 요금표가 있으나 금액은 원문 미확인 — [Austin FAQ](https://www.austintexas.gov/sites/default/files/files/Development_Services/RES_CityofAustinPre-CheckFAQ.pdf); [Archistar pricing](https://archistar.ai/pricing/); [Capterra](https://www.capterra.com/p/213621/Archistar/)
- Zoneomics: 2026-07-30 'Bassett.ai' 발표(챗봇이 아니라 용도지역 업무 에이전트 계층이라고 자칭). 부동산 거래 플랫폼 Crexi 에 자연어 용도지역 질의 탑재. **정확도는 회사 주장뿐, 제3자 측정 자료 못 찾음** — [Business Wire 2026-07-30](https://www.businesswire.com/news/home/20260730213296/en/Zoneomics-Launches-Bassett.ai-the-AI-Operating-System-for-Zoning-Intelligence); [Zoneomics×Crexi](https://www.zoneomics.com/blog/crexi-introduces-ai-powered-zoning-intelligence-with-zoneomics)
- UpCodes Copilot: 사용자당 월 과금, Copilot 등급에 AI 질문 무제한, Enterprise 는 문의. 금액은 검색 요약에 없음 — 확인 필요 — [UpCodes pricing](https://cms-v2.up.codes/pricing)
- PermitFlow(신청자용 인허가 대행 소프트웨어): 가격 비공개(문의) — [Capterra](https://www.capterra.com/p/10013903/PermitFlow/)
- CivCheck(관청용 AI 도면 심사): 2025-10 Clariti 에 인수, 가격 비공개 — [SoftwareOne 목록](https://platform.softwareone.com/product/civcheck/PCP-9357-8562); [CB Insights 비교](https://www.cbinsights.com/compare/comply-ai-vs-symbium)
- Symbium(관청용 즉시 인허가 플랫폼): 가격 확인 못 함 — [Bryan Boyer 도시에](https://www.bryanboyer.com/chaindrain/research/dossier/symbium/)
- Gridics: 이번 검색에서 자료 못 찾음 — 확인 필요.
- 플로리다 도시연맹이 2026-08 'AI 건축 인허가 도구 구매 가이드'를 냄(원문 미열람) — [flcities.com PDF](https://www.flcities.com/wp-content/uploads/2026/08/Buyers-Guide-AI-Tools-for-Building-Permitting.pdf)
- Urban Institute 는 범용 AI 도구를 한 도시의 용도지역 조례로 시험했는데, 시스템 프롬프트·맞춤 설정을 해도 도움이 안 되는 답이 잦았고 원인 다수가 **검색(retrieval) 실패**였다고 보고(검색 요약 기준, 원문은 403으로 열지 못함) — [Urban Institute](https://www.urban.org/urban-wire/how-can-local-governments-use-ai-answer-community-members-questions-about-zoning-and)
- Esri 는 GIS 기반 LLM 이 도시계획 질문에 답하는 사례를 소개(원문 미열람) — [Esri ArcNews](https://esri.com/about/newsroom/arcnews/gis-based-large-language-model-answers-city-planning-questions)

**데이터 원천(국내)**
- 공공데이터포털에 조례 조문 데이터(조례명, 조·항·호·목, 조문 내용, 소관부서, 제개정일) API 가 있고 인증키·활용신청 필요, 초당·일일 호출 한도 있음. 법제처 신구법 본문 조회 API 는 무료로 표시 — [data.go.kr 15057041](https://www.data.go.kr/data/15057041/openapi.do); [data.go.kr 15150663](https://www.data.go.kr/data/15150663/fileData.do)
- 법제처 자치법규 입안 안내서는 공공누리 제4유형(상업적 이용 금지·변경 금지)이라는 표기가 있으나, API 로 받은 조문 데이터에 같은 조건이 붙는지는 확인 못 함 — 같은 검색 결과. 법령·조례 자체는 저작권 보호 대상이 아니라는 저작권법 제7조 해석이 일반적이지만 API 이용약관과는 별개 — 확인 필요.

### Inferences
- 국내 시장에서 "용도지역 Q&A"는 이미 랜드북(유료, 지구단위계획까지)과 무료 프리뷰(비드래프트), 지역 시범(머대노), 정부 무료 서비스(2027)가 겹친다. 맵샷이 필지 단위 Q&A 로 들어가면 2027년에는 **정부가 같은 것을 무료로** 하게 된다.
- 잘 되는 곳은 숫자(건폐율·용적률·허용 용도)를 LLM 이 아니라 규칙·표가 낸다. 맵샷이 한다면 같은 원칙이어야 한다(`constraints.md` 6번 "식별자는 서버가 매핑"과 같은 맥락).
- 필지 단위 Q&A 는 사용자가 찍은 위치가 서버로 가야 하므로 맵샷 위치 규칙(7번)과 충돌하고, 2026-11-25 접은 '필지 정보 조회'와 같은 길이다. 위치와 무관한 **"지자체 × 용도지역" 단위 규제표**(예: "성남시 제2종일반주거지역 건폐율·용적률·허용 용도, 근거 조문 링크")는 사용자 위치 없이 만들 수 있다.

### Gaps
- 엘리펀트·하우빌드·LH·Gridics·TestFit 의 AI 기능과 가격: 이번 검색에서 자료 없음.
- 랜드북·머대노·비드래프트의 정확도 측정치·불만 사례: 못 찾음.
- 국가법령정보 공동활용 API(open.law.go.kr) 자치법규 본문의 상업적(광고 수익) 이용 조건: 원문 미확인.

## 2. 문서 이해 (결정고시·지구단위계획 결정도서·도시계획위원회 회의록) 와 인허가 알림 + AI 요약

### Takeaway
영국은 정부가 직접 "계획 문서에서 데이터 뽑기(Extract)", "의견서 요약(PlanAI)", "신청서 검증·보고서 초안(Xylo)"을 2026년에 시험 중이고, 민간 알림 서비스(Searchland 등)는 "신규 신청·문서 업로드 알림 + AI 요약"을 상위 요금제에 넣었다. 국내에서 결정고시 변경분을 AI 로 뽑아 알려주는 공개 서비스는 랜드북(지구단위계획 해석) 외에는 찾지 못했다. 맵샷의 기존 뉴스 브리핑 파이프라인과 가장 가까운 영역이다.

### Cited Findings
- 영국 MHCLG(2026-04-13): Xylo Core(리즈시) — 신청서 검증, 관련 이력·정책 찾기, 보고서 초안 작성, 3개월 실제 신청 시험에서 담당관 1인당 **주 1일 절약**. PlanAI(그레이터 케임브리지 + 리버풀대) — 공공 의견 3건을 **16분**에 요약(수작업 18.5시간, 98% 절감, 초기 시험). Extract — 잉글랜드 계획 데이터 추출 도구(2026-04-15 글, 내용은 원문 미확인). PropTech Innovation Fund 6차 £240만, 최대 12개 시범(2026 여름~2027 초) — [MHCLG Digital 2026-04-13](https://mhclgdigital.blog.gov.uk/2026/04/13/the-planning-technology-projects-changing-the-planning-system/); [MHCLG 2026-06-17 AI 도구 발표 보도 정리](https://mhclgmedia.blog.gov.uk/2026/06/17/coverage-of-ai-planning-tools-announcement/)
- Searchland(영국): 1990년 이후 신청 2,300만 건, 전 의회 커버, 24시간마다 갱신. 신규 문서 업로드·상태 변경 알림. 부지별 계획 이력·정책·제약을 "Ask AI"로 요약. AI Assistant 가 최상위(Unlimited) 전용이라는 페이지와 전원 사용 가능하다는 페이지가 충돌 — [Searchland 건축가·플래너용](https://searchland.co.uk/use-cases/architects-and-planners); [Searchland vs LandInsight](https://searchland.co.uk/searchland-vs-landinsight)
- LandInsight(LandTech): 용도·세대수·승인/반려 필터로 신청 알림(이메일·앱). AI 어시스턴트는 최상위 요금제(경쟁사 비교 페이지 주장). 알림에 AI 요약이 붙는지는 확인 못 함 — [LandTech](https://land.tech/how-do-i-find-opportunities-before-the-competition)
- PlanWatch(영국): 의회 등록부·planning.data.gov.uk 를 다시 확인해 몇 시간 안에 이메일 알림(2026-12-07 갱신된 비교 페이지, 자사 주장) — [PlanWatch](https://planwatch.co.uk/compare/searchland-alternative)
- 국내 원천: 국토부 '토지이음 고시목록'은 고시번호·고시일·링크·고시명만 있고 상세는 링크로 보라고 함. **갱신 주기 연 1회**, 무료, 이용허락 제한 없음 표기. 토지이음 웹 목록은 결정고시·지형도면고시·실시계획인가고시로 나뉨 — [data.go.kr 15083101](https://www.data.go.kr/data/15083101/fileData.do)
- 랜드북은 지구단위계획 결정도 규칙을 필지 단위로 풀어 설명하고 고시 원문 해당 쪽에 링크한다(1절 참조) — [랜드북](https://www.landbook.net/)
- 도시계획위원회 회의록·심의결과를 AI 로 요약하는 국내 서비스: 찾지 못함.

### Inferences
- 맵샷에 가장 맞는 다음 기능 후보: **"이번 주 결정고시 브리핑"** — 공개된 고시 제목(+가능하면 본문 텍스트)을 묶어 Gemini 로 "어디서 무엇이 바뀌었나(용도지역 변경, 지구단위계획 결정·변경, 도시계획시설)"를 분류·요약. 입력이 공공 고시라 무료 티어 대상이고, 사용자 위치가 없고, 기존 뉴스 브리핑 배치에 얹을 수 있다. 행정구역 대표점으로 기존 도시소식 지도 레이어에도 올릴 수 있다.
- 걸림돌은 입력이다. 공공데이터 고시목록은 연 1회라 매일 쓰기 어렵고(`constraints.md` 5번과 같음), 토지이음 웹 게시판을 매일 읽으려면 약관·robots 확인이 먼저다. 고시 본문이 PDF·HWP 첨부·스캔 도면인 경우가 많을 것으로 보이는데(추정, 확인 필요), 텍스트 추출이 안 되면 제목만으로 분류하게 되어 품질이 뉴스 브리핑보다 얕아진다.
- 지구단위계획 결정도(도면) 해석은 이미지 이해가 필요해 토큰이 크고, 랜드북의 유료 핵심 기능과 정면으로 겹친다. 맵샷 규모에서는 하지 않는 쪽이 맞다.
- 도시계획위원회 심의결과는 지자체 홈페이지에 흩어져 있어(추정) 수집 비용이 크다. 서울시 등 몇 곳만 먼저 보는 식의 축소판이 현실적.

### Gaps
- 토지이음 고시 상세(본문·첨부) 자동 수집 허용 여부, 첨부 형식 비율(PDF/HWP/이미지): 확인 필요.
- 도시계획위원회 심의결과 공개 형식·API: 조사하지 못함.
- 국내 인허가 알림 + AI 요약 서비스(예: 부동산 플랫폼 내 기능): 못 찾음.

## 3. 대지분석 보고서 자동 생성

### Takeaway
"주소 → 주변 시설·교통·인구·규제 요약 보고서"는 해외(Searchland Ask AI, Archistar, 영국 PlaceMaker)와 국내(랜드북, 비드래프트 대지 설계)에 있다. 맵샷에서는 핵심 입력이 **사용자가 고른 위치**이므로 위치 규칙과 정면으로 충돌하고, 2026-11-25 접은 필지 정보 조회와 같은 길이다.

### Cited Findings
- 영국 PlaceMaker(플리머스시 + Urban Intelligence): 제약 지도, 토지 소유, 밀도 계산, 대시보드로 부지 적합성 평가. 수치 효과 없음, AI 라고 명시하지도 않음 — [MHCLG Digital 2026-04-13](https://mhclgdigital.blog.gov.uk/2026/04/13/the-planning-technology-projects-changing-the-planning-system/)
- Searchland: 부지별 계획 이력·정책·제약을 AI 가 요약 — [Searchland](https://searchland.co.uk/use-cases/architects-and-planners)
- 비드래프트 '빌딩' 대지 설계: 지번 → 브이월드 공공데이터(용도지역·면적·공시지가) → 법정 상한 내 매스, 일조 시뮬레이션 — [다음/지디넷 2026-07-10](https://v.daum.net/v/20260710154951387)
- 개인 개발자 블로그 사례도 "주소만 넣으면 건물 생성"을 만들면서 "건폐율·용적률은 법정 상한 기준, 실제 한도는 조례 확인 필요"라고 명시 — [브런치 @seawolf/150](https://brunch.co.kr/@seawolf/150)

### Inferences
- 맵샷에서 가능한 변형은 **브라우저 안에서만 도는 대지분석 요약**(사용자 브라우저가 공공 API 를 직접 부르고, LLM 없이 규칙·템플릿 문장으로 표 생성)이다. 서버가 좌표를 보지 않으므로 위치 규칙을 지킨다. 다만 브라우저에서 부를 수 있는 공공 API(CORS 허용, 키 노출 허용)가 있는지 확인 필요. 브이월드 타일은 CORS 가 열려 있다는 실측이 있지만(`constraints.md` 2번) 데이터 API 는 별개.
- LLM 이 들어가면 입력에 사용자 위치(주소)가 포함되어 Gemini 로 넘어간다. 유료 키라도 "위치를 서버·외부로 보내지 않는다"는 규칙을 다시 정해야 하므로, 맵샷 기준으로는 **LLM 없는 버전만 후보**.
- 지도 이미지(위성) 위에 분석을 얹는 것은 구글 위성 위 트레이싱 금지 등 약관 1번과도 엮인다.

### Gaps
- 브라우저에서 직접 호출 가능한 공공 API(토지이용계획 열람, 대중교통, 인구) 목록과 CORS·키 정책: 조사 안 함.
- 대지분석 보고서 AI 의 정확도·불만 사례: 못 찾음.

## 4. 규제 기반 생성 설계·매스 스터디 (Forma, TestFit, 빌드잇, 스페이스워크)

### Takeaway
이 영역은 3D 엔진·규칙 엔진 개발이 핵심이고 LLM 비중이 작다. 상용 도구는 연 수백~수천 달러이고 국내에도 무료 프리뷰(비드래프트)와 유료(랜드북)가 있다. 맵샷(1인, 작은 서버, 지도 이미지 서버 처리 불가)에는 맞지 않는다.

### Cited Findings
- Autodesk Forma: 제3자 목록 기준 사용자당 월 $185 / 연 $1,460 / 3년 $4,380(TrustRadius). Capterra·G2 는 견적. Autodesk 스토어의 'Forma Site Design' 연 US$510 표기는 페이지가 혼잡해 확인 필요. Forma·Forma Site Design·Forma for Buildings 상품명이 출처마다 섞여 있음 — [TrustRadius](https://www.trustradius.com/products/autodesk-forma/pricing); [Autodesk Forma Site Design](https://www.autodesk.com/products/forma-site-design/buy); [Capterra](https://www.capterra.com/p/218046/Autodesk-Construction-Cloud/pricing/)
- TestFit: 가격·AI 기능 자료 못 찾음 — 확인 필요.
- 텐일레븐 '빌드잇': "누구나 건축 설계가 가능한 플랫폼"으로 소개, AI 설계·모듈러·디지털 트윈. 요금 자료 없음 — [벤처스퀘어](https://www.venturesquare.net/950494/)
- 스페이스워크: AI 건축·가격추정 엔진으로 개발 사업성 평가 모델(2022 보도), 현재 랜드북 요금은 1절 — [머니투데이 2022-01-07](https://www.mt.co.kr/future/2022/01/07/2021123009040197426); [랜드북](https://www.landbook.net/)
- 비드래프트 '빌딩': 세대 평면(KS 기준, DXF·PDF·IFC·물량·공사비)과 대지 매스, 무료 프리뷰(2026-07) — [다음/지디넷 2026-07-10](https://v.daum.net/v/20260710154951387)

### Inferences
- 맵샷이 할 수 있는 최소형은 "대지면적 × 건폐율·용적률 → 최대 바닥면적·연면적 계산기"(LLM 불필요, 프론트 계산) 정도다. 학생·실무자 체류시간용 보조 도구로는 의미가 있으나 차별점은 없다.
- 3D 매스·평면 생성은 하지 않는 것이 맞다(개발량, 건축사법상 설계 영역과의 경계, 이미 무료 경쟁자 존재).

### Gaps
- TestFit, 빌드잇, 엘리펀트 가격: 못 찾음.

## 5. 실패·불만 사례와 법적 리스크 (해외 + 변호사법·건축사법)

### Takeaway
도시계획 AI 챗봇 자체를 상대로 한 소송은 찾지 못했지만, 공공 챗봇이 위법한 안내를 한 사례(뉴욕시 2024), 챗봇 안내에 회사 책임을 인정한 사례(에어캐나다), ChatGPT 로 쓴 조례에 없는 용도지역이 들어간 사례(조지아 킹즐랜드)가 있다. 국내에서는 **무료·일반 정보 제공은 변호사법 위반으로 보기 어렵다**는 쪽이 우세하나 가이드라인은 미확정이다.

### Cited Findings
- 뉴욕시 MyCity AI 챗봇이 사업자에게 법을 어기라는 취지의 답을 했다는 보도(2024-04) — [Fortune 2024-04-04](https://fortune.com/2024/04/04/new-york-city-ai-chatbot-telling-businesses-to-break-law/); [Fast Company](https://www.fastcompany.com/91077664/nyc-ai-chatbot-business-advice-violate-laws)
- UNC 행정대학원(2024-05): 주민이 시 챗봇의 잘못된 ADU 인허가 안내를 믿는 시나리오로 책임 문제 분석, 부정확할 수 있다는 **명확한 경고 게시** 권고. 에어캐나다 챗봇 사건(BC 민사분쟁심판소)을 선례로 듦 — [UNC SOG 2024-05](https://canons.sog.unc.edu/2024/05/unpacking-the-potential-risks-of-generative-ai-chatbots-on-local-government-websites/)
- 조지아 킹즐랜드: 시 관리자가 ChatGPT 로 데이터센터 조례를 쓰는 과정에서 시에 없는 '중공업' 용도지역을 인용, 법정 공청회 없이 통과, 이후 폐지(정보공개 청구로 채팅 기록 공개, 2026 보도로 보임 — 날짜 확인 필요) — [TechRadar](https://techradar.com/pro/reword-this-without-sound-ing-like-we-broke-the-law-georgia-city-manager-reportedly-drafted-a-data-center-ordinance-with-a-zoning-district-that-doesnt-exist-using-chatgpt); [Futurism](https://futurism.com/artificial-intelligence/city-manager-chatgpt-ordinance-draft-ai-chatbot)
- Planetizen(Tom Sanchez): 용도지역 조례는 개정되고 기준이 바뀌므로 2년 전 맞던 답이 지금 틀릴 수 있음, 실제 조례와 대조하고 사람이 결정권자로 남아야 함 — [Planetizen 환각 방지 5가지](https://www.planetizen.com/blogs/138102-5-ways-hallucination-proof-your-ai-output); [Planetizen AI 인허가](https://www.planetizen.com/blogs/138425-ai-really-panacea-our-permitting-woes)
- 정부 사전진단 서비스도 "최종 허가 아님", 책임 주체·이용자 보호 범위 미정, 법령·조례 최신성이 리스크(법무법인 세종, 2026-11-12) — [법률신문](https://www.lawtimes.co.kr/news/articleViewAmp.html?idxno=229280)
- 변호사법(검색 요약 기준): 2025-06 법무부 리걸테크 가이드라인 발표 → "사실상 규제" 비판 → 백지화 보도 → 2026-05 제도개선위원회에서 재검토, 시기·범위 미정. 2025-09 서울고법(2025누6423)은 AI 가 정해진 질문으로 정보를 받아 문서를 생성하는 것을 변호사법 위반으로 보기 어렵다는 취지. 변호사법 위반은 주로 **비변호사가 대가를 받고** 법률사무를 할 때 성립한다는 설명. 변협은 법무법인의 무료 AI 상담을 광고규정 위반으로 문제 삼아 과태료 1,000만 원 — [법률신문 가이드라인 백지화](https://www.lawtimes.co.kr/news/articleViewAmp.html?idxno=227507); [다음 2025-06-16](https://v.daum.net/v/20250616180103953); [파이낸셜뉴스 2026-05-25](https://www.fnnews.com/news/202605251908219357); [법률신문 변협 과태료](https://www.lawtimes.co.kr/news/203074); [유료 법률 AI챗봇의 위험성 2026-05-06](https://v.daum.net/v/20260506134147110)
- 건축사법: 건축물 설계는 건축사 업무 영역이라는 점은 일반 지식이나, AI 가설계·규제 안내 서비스가 건축사법 위반인지 다룬 판례·해석은 이번 검색에서 못 찾음 — 확인 필요. 머대노가 건축사사무소 운영이고 "확인 못 한 질문은 건축사 상담으로" 넘기는 구조인 점은 이 경계를 의식한 설계로 보임(추정) — [머니투데이 2026-09-30](https://www.mt.co.kr/tech/2026/09/30/2026093008555278385)

### Inferences
- 맵샷은 무료·광고 수익이라 변호사법의 "대가" 요건에서는 비교적 안전하지만, 광고 수익이 '간접 대가'로 해석될 여지는 확인 필요. 개별 필지에 대한 "지을 수 있다/없다" 판정은 법률·설계 자문으로 오인되기 쉽다. **일반 정보(지자체×용도지역 표 + 원문 링크)** 로 범위를 좁히고, 개별 판정 문장을 만들지 않는 것이 리스크가 가장 작다.
- 오답의 실제 피해는 토지 매입·계약 판단이다(정부 서비스도 "계약 전 창구 확인" 안내). 맵샷 이용자(실무자·학생)는 원문을 확인할 능력이 있으므로 모든 수치에 조문 링크를 붙이는 구조가 적합하다.
- 조례 개정 반영 지연이 가장 흔한 오답 원인이 될 것(Planetizen 지적과 같음). 표마다 "기준일"을 표시하고 개정 감지(제개정일 필드) 때만 다시 생성해야 한다.

### Gaps
- 국내 부동산·건축 AI 서비스의 오답으로 인한 분쟁·소송 사례: 못 찾음.
- 광고 기반 무료 서비스가 변호사법상 '대가'에 해당하는지에 대한 해석: 못 찾음.

## 6. 맵샷 적합성 평가와 1회당 LLM 비용

### Takeaway
제약을 모두 통과하는 것은 (A) 결정고시·도시계획 고시 주간 브리핑, (B) 지자체×용도지역 규제 설명표(사전 생성, 정적 페이지) 두 가지다. 둘 다 사용자 입력·위치가 없는 공개 데이터 배치라 비용이 예측 가능하다. 실시간 필지 Q&A·대지분석 LLM 보고서는 위치 규칙과 비용 상한 때문에 후보에서 뺀다.

### Cited Findings
- Gemini 가격(검색 요약 기준, 모델명이 출처마다 달라 확인 필요): 최신 Flash 계열 입력 $0.75 / 출력 $3.75 (1M 토큰당, **2026-12-31까지 도입가**), **2027-01-01부터 $1.50 / $7.50**. Flash-Lite 계열 입력 $0.30 / 출력 $2.50. 출력 가격에 thinking 토큰 포함, Batch·Flex 요금 별도 — [Gemini API pricing](https://ai.google.dev/gemini-api/docs/pricing); [Vertex AI pricing](https://cloud.google.com/vertex-ai/generative-ai/pricing)
- 맵샷 기존 제약: LLM 은 묶어서 호출, 묶음 출력이 토큰 한도에 잘린 전례(2026-11-25), 재시도 상한 필수, 무료 티어는 공개 콘텐츠만 — `architecture/constraints.md` 6번 (내부 문서)

### Inferences (비용은 모두 추정. 토큰 수는 한국어 공문서 기준 대략치, 환율 1,400원/$ 가정)

| 후보 | 위치 규칙 | 지도 약관 | 인프라 | 법적 리스크 | 1회 토큰(추정) | 1회 비용 (2027 Flash $1.5/$7.5) | 월 비용 추정 | 판단 |
|---|---|---|---|---|---|---|---|---|
| A. 결정고시 주간/일간 브리핑 | 통과(공개 고시, 행정구역 대표점) | 무관 | 기존 배치에 추가 | 낮음(공공 고시 요약, 출처 링크) | 고시 30건 제목+요지 묶음 입력 ~6k, 출력 ~2k | ~$0.024 (약 34원) | 매일 1회 ~$0.7 (약 1,000원). 본문까지 넣어 건당 8k 입력·0.5k 출력 × 30건이면 하루 ~$0.47, 월 ~$14 | **1순위.** 단, 입력 원천(토지이음 상세 수집 허용) 확인이 먼저 |
| B. 지자체×용도지역 규제 설명표 (사전 생성) | 통과(사용자 위치 없음) | 무관 | 정적 페이지(SEO) | 중간(숫자는 조례 표에서 규칙으로 뽑고 LLM 은 설명만, 조문 링크·기준일 표시) | 조례 발췌 ~5k + 국토계획법 시행령 해당 조 ~2k 입력, 출력 ~1k | ~$0.018 (약 25원) | 일회성: 지자체 약 240곳 × 용도지역 21종 ≈ 5,000건 → ~$90(추정, 무료 티어로 나누어 돌리면 0원 가능 — 조례는 공개 콘텐츠). 이후 개정분만 월 수십 건 → 월 $1 미만 | **2순위.** 체류시간·검색 유입용. 숫자를 LLM 이 만들지 않게 하는 게 조건 |
| C. 도시계획위원회 심의결과 요약 | 통과 | 무관 | 지자체별 수집기 필요 | 낮음 | 회의 1건 ~10k 입력, 1k 출력 | ~$0.023 | 서울만 월 수 건 → 1달러 미만 | 3순위. 수집 비용(개발 시간)이 문제 |
| D. 필지 단위 "뭘 지을 수 있나" 실시간 Q&A | **충돌**(좌표·주소가 서버·LLM 으로) | 무관 | 사용자 수 비례 호출 | **높음**(개별 판정, 정부·랜드북과 경쟁) | 질문 1회 입력 ~7k, 출력 ~0.8k | ~$0.017 (약 23원) | 하루 1,000 질문이면 하루 ~$17, 월 ~$500 → 광고 수익으로 감당 불가(추정) | **제외** |
| E. LLM 대지분석 보고서 | **충돌** | 위성 위 분석은 약관 1번과 엮임 | 동일 | 중간 | 입력 ~5k, 출력 ~2k | ~$0.023 | 사용자 수 비례 | **제외**(LLM 없는 브라우저 계산기 형태만 검토) |
| F. 생성 설계·매스 | 해당 없음 | 서버 이미지 불가 | 3D 엔진 개발 | 건축사법 경계 확인 필요 | — | — | — | **제외** |

- A 는 기존 뉴스 브리핑과 같은 배치·같은 품질 평가(LLM 심판 하루 1회)·같은 폴백 구조를 재사용할 수 있어 1인 개발 부담이 가장 작다. 다만 2026-12-07 브리핑 일원화 결정과 충돌하지 않게 "브리핑 안의 꼭지"로 넣는 편이 맞아 보인다(입찰 꼭지를 넣은 2026-12 사례와 같은 방식, 추정).
- B 는 묶음 처리(조례 1개 → 그 지자체 용도지역 21종을 한 번에)로 호출 수를 240회 수준으로 줄일 수 있으나, 출력이 길어져 토큰 한도에 잘릴 위험이 있다(2026-11-25 전례). 3~5종씩 나눠 묶는 편이 안전.
- 2027-01-01 Flash 가격이 두 배가 되므로(출처 기준), A·B 의 비용 추정도 그 가격으로 잡았다. Flash-Lite 로 내리면 대략 1/3~1/5.

### Gaps
- Gemini 현재 모델명·가격·Batch 할인율: 출처끼리 엇갈려 확인 필요.
- 조례 텍스트 길이(용도지역별 건폐율·용적률 조항, 별표 포함) 실측: 하지 않음. 위 토큰 수는 추정.
- 토지이음 고시 상세 본문이 텍스트인지 첨부 이미지인지: 확인 필요. A 의 품질과 비용이 여기에 달려 있다.
