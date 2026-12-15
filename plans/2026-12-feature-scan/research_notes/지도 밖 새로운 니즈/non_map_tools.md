# 지도 밖 새로운 니즈 — 도시계획·건축 실무자가 쓰는 지도 외 도구·커뮤니티·AI

> 조사일 2026-12-15. 웹 검색 결과 기준이며 대부분 2차 출처(리뷰 사이트·언론)다. 숫자마다 출처와 시점을 적었다.
> 제외: 지도·GIS 표시, 입찰 모음, Planetizen 류 뉴스·구인, CADMapper(이미 조사함).
> 맵샷 한계(`architecture/constraints.md`): 과금 불가(사업자등록 없음), 인프라 비용 추가 불가, 사용자 위치 수집 불가, 개별 질문에 법령 답변 불가(행정사법 제2조·제3조), 사람이 검토하지 않은 LLM 대량 페이지는 애드센스·검색 정책에 걸림.

## 1. 법규·조례 검색과 AI Q&A (zoning·건축법)

### Takeaway
해외에서는 조닝 데이터·법규 검색이 월 $39~$279 구독으로 팔리고 시드~시리즈A 규모 투자를 받았다. 국내에서는 2026년에 대기업 실증(희림·메가존)과 건축사사무소의 '머대노'(부산 강서구 시범)가 막 나온 단계다. 공통된 교훈은 "LLM 이 조문을 직접 해석하면 틀린다. 룰엔진이나 출처 링크로 받치고, 모르는 건 사람에게 넘긴다"이다. 맵샷은 개별 질문에 답하는 Q&A 는 할 수 없다. 대신 "질의회신·해석례를 조문 순서로 찾아보는 색인"은 할 수 있다.

### Cited Findings
- **Zoneomics** (미국 조닝 데이터·AI): 2024-10 시드 $3M 보도가 있다([Signalbase](https://www.trysignalbase.com/news/funding/zoneomics-secures-3-million-in-seed-funding-to-revolutionize-real-estate-intelligence)). 반면 Dealroom 은 "외부 투자 없음"으로 표시해 엇갈린다([Dealroom](https://app.dealroom.co/companies/zoneomics)). 확인 필요.
- Zoneomics 가격(2026-12 검색 시점 가격 페이지): Due diligence Essentials $92/월, Advanced $279/월, 초과 시 조닝 검색 $2.50/건, AI 어시스턴트 Bassett $0.50/질의. 페이지마다 일부 숫자(브리프 $55 vs $65)가 다르다([Zoneomics pricing](https://www.zoneomics.com/pricing/zoning-due-diligence), [pricing](https://www.zoneomics.com/pricing)).
- Zoneomics 는 2026-07 AI 제품 Bassett.ai 를 냈다. CREXI(상업용 부동산 매물 플랫폼)·TestFit(배치 검토 도구)에 데이터를 공급한다([BusinessWire 2026-07-30](https://www.businesswire.com/news/home/20260730213296/en/Zoneomics-Launches-Bassett.ai-the-AI-Operating-System-for-Zoning-Intelligence), [Zoneomics 블로그](https://www.zoneomics.com/blog/crexi-introduces-ai-powered-zoning-intelligence-with-zoneomics)). 실제 돈을 내는 쪽은 개발·부동산 업계 B2B 다.
- **Gridics** (마이애미, 조닝 엔진): 총 $7.65M(7회), 최근 라운드는 2020-01 시리즈A $4M([CB Insights](https://www.cbinsights.com/company/gridics/financials)). 고객은 시·카운티와 부동산 업계다([GovTech](https://www.govtech.com/biz/Real-Estate-Startup-Gridics-Works-to-Streamline-Miamis-Zoning-Process.html)).
- **UpCodes** (건축 법규 검색, 미국): 가격은 출처마다 다르다. Essentials $39~45/월, Professional $68/월([G2](https://www.g2.com/products/upcodes/pricing), [PricingSaaS](https://pricingsaas.com/companies/up)). 무료 계정으로 법규 검색이 된다는 말은 3자 리뷰뿐이다(확인 필요). 투자 누적은 $7.6M(TechCrunch)과 $4.15M(Tracxn)으로 엇갈린다([TechCrunch](https://techcrunch.com/?p=2550120), [Tracxn](https://tracxn.com/d/companies/upcodes/__Qsd6N_xl2MSTM2As1dL436nux9zU3Tp7zlloUsRzxUE)). 2023 시리즈A $3.5M 때 AI 어시스턴트 Copilot 을 냈다([Archinect](https://archinect.com/news/article/150351796/code-compliance-platform-upcodes-launches-ai-assistant-and-raises-3-5-million)).
- "Codify AI", "ZoningGPT", "UrbanForm" 은 이번 검색에서 제품 정보를 찾지 못했다(아래 Gaps).
- **LLM 조닝 Q&A 의 품질 문제:** Urban Institute 가 Minneapolis 조닝으로 시험한 결과 검색 증강(RAG) 도구가 맞는 조항을 잘 못 찾았다. 특히 여러 조항에 걸친 질문에서 그랬고, 조닝 문서를 통째로 넣어도 나아지지 않았다([Urban Wire](https://www.urban.org/urban-wire/how-can-local-governments-use-ai-answer-community-members-questions-about-zoning-and-land-use-policies)).
- 도시 단위 시제품: 덴버 조닝 챗봇(시 공식 아님, 2023-11, [Planetizen](https://planetizen.com/news/2023/11/125523-denver-inspired-chatbot-serves-prototype-ai-city-planning-and-zoning)), 밀워키 도시계획위원이 Claude Code 로 만든 조닝·동네계획 Q&A 시제품([Urban Milwaukee](https://urbanmilwaukee.com/?p=946359)). 둘 다 공식 서비스가 아니다.
- **국내 — 머대노(스페이스클라우드건축사사무소, 2026-09-30 출시):** 주소를 넣으면 룰엔진이 법령·조례로 지을 수 있는 용도·개략 규모를 판정한다. AI 는 룰엔진 결과와 조항을 근거로만 답하고, 근거를 확인할 수 없는 질문은 건축사 상담으로 넘긴다. 부산 강서구 시범이다. 건축사 5명이 필지 5곳을 검토할 때 평균 117클릭·약 1시간 걸렸다는 비교 시험을 함께 냈다. 가격·이용자 수는 기사에 없다([머니투데이 2026-09-30](https://www.mt.co.kr/tech/2026/09/30/2026093008555278385)).
- **국내 — 희림건축·메가존클라우드:** 건축 법규 검토 AI 에이전트 실증을 2026-04 완료했다. AWS Bedrock AgentCore 기반이고 서울 리전에서 돌린다(사내용)([다음/뉴스 2026-04-22](https://v.daum.net/v/20260422094100773), [파이낸셜뉴스](https://www.fnnews.com/news/202604220949386526)).
- **국내 — 비드래프트 'Building':** 건축 설계 AI 오픈 리서치 프리뷰를 무료로 공개했다(2026-07). 건축법 약식 검토(채광·환기·최저주거기준)가 들어 있고, "법적 효력 없는 개념설계 참고자료"라고 밝힌다([다음/뉴스 2026-07-10](https://v.daum.net/v/20260710154951387)).
- **국내 — 랜드북(스페이스워크):** 토지 형태와 적용 법규로 최대 수익 배치를 찾는다. 2020-01 시리즈A 100억원대([머니투데이 2022-01](https://www.mt.co.kr/future/2022/01/07/2021123009040197426)). 빌드잇(텐일레븐)은 AI 설계 플랫폼([벤처스퀘어](https://venturesquare.net/?p=950494)). 두 곳 다 최근 이용자 수는 찾지 못했다.
- **국내 해석례 자료:** 국토부 「건축행정 길라잡이」(2013)와 AURI 「해석례로 읽는 건축법 2024」가 있다. 후자는 국토부·법제처 해석을 건축법 장·조문 순서로 다시 배열했다([AURI 자료](https://brb.auri.re.kr/main/file/lawmaking2.pdf)). 서울시도 『건축법/서울시건축조례 질의 회신집』을 냈다(공지 2014~2016, 최신판인지 확인 필요)([서울시 주택분야 누리집](https://news.seoul.go.kr/citybuild/archives/60507)). 개인이 1947~2026 질의회신을 모은 블로그도 있다([qnaqc.co.kr](https://qnaqc.co.kr/%ea%b1%b4%ec%b6%95%eb%b2%95%ec%9d%bc%ed%83%80%eb%b0%95%ec%82%ac%ec%9d%98-%ec%a7%88%ec%9d%98%ed%9a%8c%ec%8b%a0-%eb%aa%a8%ec%9d%8c%ec%a7%9119472026_%eb%b8%94%eb%a1%9c%ea%b7%b8/)). 개인이 직접 모을 만큼 수요가 있다는 신호다.
- 법제처 오픈API 일부는 공공데이터포털에 "무료 신청가능"으로 올라 있다([data.go.kr 15057041](https://www.data.go.kr/data/15057041/openapi.do)). 자치법규 API 의 무료 조건은 확인하지 못했다. 자치법규정보시스템은 [elis.go.kr](https://elis.go.kr/sysinfo/guide).

### Inferences
- 해외 성공 사례의 돈은 "조닝을 데이터로 만든 것"(필지별 구조화 데이터, API)에서 나온다. 챗봇 자체가 아니다. 맵샷은 필지 데이터 저장(브이월드 결과 저장 금지)과 개별 질의 응답(행정사법)이 막혀 있어 이 모델을 그대로 따라 할 수 없다.
- 맵샷에 맞는 형태는 **'건축법·국토계획법 해석례 색인'**이다. 공개된 질의회신·법령해석을 조문별로 묶고, 원문 링크와 기준일을 단다. 개별 질문에 답하지 않으니 행정사법과 부딪히지 않는다. 사람이 고른 정적 페이지라 애드센스에도 맞다. 조건은 "원문이 공공누리 등으로 재게시 가능한가"다. 확인 필요(법제처 법령해석례는 공개, 국토부 질의회신 재게시 조건은 미확인).
- LLM 은 쓰더라도 "조문 요약·분류 태그"를 미리 만들고 사람이 검토하는 데까지만 쓴다. 사용자 질문을 실시간으로 받는 채팅은 하지 않는다(Urban Institute 결과도 품질 근거).
- 머대노처럼 필지에서 시작하는 사전 검토는 위치 입력과 필지 데이터가 필요하고, 결과가 사실상 개별 법령 판단이다. 맵샷에는 맞지 않는다.

### Gaps
- Codify AI, ZoningGPT, UrbanForm: 이번 검색에서 제품·가격·투자 정보를 찾지 못했다. 이름이 다르거나 규모가 작을 수 있다. 확인 필요.
- UpCodes·Zoneomics 이용자 수: 회사가 말하는 "수천 명"(Zoneomics 페이지 제목) 외에 검증된 숫자가 없다.
- 머대노·랜드북·빌드잇 국내 이용자 수, 유료 전환율: 찾지 못했다.
- 국토부 질의회신을 그대로 다시 게시해도 되는지(저작권·공공누리 유형): 확인 필요.

## 2. 주민 참여·공청회 도구, 계획 문서 리더

### Takeaway
해외 시장은 지자체가 사는 SaaS(EngagementHQ, Social Pinpoint→Open Point, Konveio)로, 모두 가격 비공개·견적제다. 인수합병으로 몇 곳에 모였다. 국내에서는 서울시가 '도시계획정보 알림서비스'(열람공고 주간 알림, 최대 3개 자치구)를 무료로 이미 하고 있다. 토지이음에는 전국 '주민의견청취 공람' 목록이 있다. 맵샷이 참여 도구 자체(의견 접수)를 만들 이유는 없다. "전국 열람공고를 한 곳에서 본다"는 빈틈은 남아 있을 수 있다.

### Cited Findings
- **EngagementHQ(Bang the Table):** Granicus 가 인수했다(타 출처 기준 2021-06). 850곳 넘는 기관이 쓴다고 Granicus 가 밝혔다([Granicus](https://granicus.com/?p=1792)). Granicus 는 이후 Indigov 등을 더 인수했다([Granicus](https://granicus.com/blog/granicus-acquires-indigov-adding-constituent-relationship-capabilities-to-government-experience-cloud/)).
- **Social Pinpoint:** Open Point 로 이름을 바꿨다. My Site Group 소유이고 2023-11 부터 Advent Partners 가 투자했다. 2023-07 MetroQuest 를 인수했다는 3자 출처가 있다(확인 필요)([engagementhub.com.au 2026-06](https://engagementhub.com.au/?p=100057)).
- 가격: EngagementHQ·Social Pinpoint 모두 공개 가격 없음, 무료 체험 없음([G2 Social Pinpoint](https://g2.com/products/social-pinpoint/pricing), [TrustRadius](https://tr-web.dev.trustradius.com/products/social-pinpoint/pricing), [Capterra EngagementHQ](https://www.capterra.co.uk/software/178066/engagementhq)).
- **Konveio(계획 문서에 의견 달기):** 가격 비공개. 소규모 지자체 리뷰어는 "프로젝트당 비용이 부담이지만 값어치는 늘고 있다"고 했고, AI 기능은 "일부 조닝 코드에서 쓰기 어렵다"고 했다([G2 Konveio](https://www.g2.com/products/konveio-document-engagement-platform/pricing)).
- **서울시 도시계획정보 알림서비스:** 선택한 자치구(최대 3곳)의 도시관리계획 열람공고·결정고시를 문자·알림톡·이메일로 매주 보낸다. 무료이고 본인인증이 필요하다. 서울도시계획포털 이용자는 2022-11-15 기준 그해 61만 명, 전년 같은 기간보다 약 40% 늘었다([서울시 내 손안에 서울 2022-11-23](https://mediahub.seoul.go.kr/archives/2006236)).
- **토지이음 '주민의견청취 공람':** 광역시도별 열람공고 목록이 있다([eum.go.kr](https://eum.go.kr/web/cp/hr/hrPeopleHearList.jsp?pageNo=557)). 검색에 걸린 페이지는 2008~2010년 공고 위주라 최신 운영 상태는 확인 필요.

### Inferences
- 해외 참여 도구는 지자체가 사는 B2G 라 맵샷(무료·광고, 사용자=실무자)과 손님이 다르다. 의견 접수 기능은 개인정보·정치적 민감성까지 따라온다. 하지 않는다.
- 빈틈 후보는 **'전국 열람공고·공청회 일정 모음'**이다. 서울만 알림이 있고 3개 구로 제한된다. 다만 (a) 이미 `constraints.md` 5번에 "토지이음 고시정보 매일 사용은 약관·robots 확인 필요"로 걸려 있고, (b) 바깥 사이트로 보내는 기능 체크(11번: 그 사이트가 이미 같은 일을 하면 링크 모음은 쓸모없다)에 걸릴 수 있다. 토지이음 공람 목록이 이미 전국을 모아 보여 준다면 가치가 작다. 성격도 '고시·공고 모음'이라 입찰 모음과 비슷하다. 기존 도시소식(고시정보)과 겹치는지 먼저 본다.
- 문서 리더(긴 계획 보고서 검색) 수요는 해외에서 Konveio 로 확인된다. 국내 도시기본계획·지구단위계획 보고서는 지자체 PDF 로 흩어져 있다. 맵샷이 PDF 를 받아 저장·색인하려면 저장 공간(비용)과 각 지자체 저작권 확인이 필요하다. 1인·무료 조건에서는 우선순위가 낮다.

### Gaps
- 토지이음 공람 목록의 현재 갱신 상태와 수집 허용(robots·약관): 확인 필요.
- 국내 지자체 중 서울 말고 열람공고 알림을 하는 곳: 찾지 못했다.
- Konveio 고객 수·매출: 찾지 못했다.

## 3. 계획 교육·레퍼런스 사이트

### Takeaway
해외 레퍼런스는 전문가 단체 유료 자료(APA PAS, 단체 구독 $695 추정)와 광고 기반 대형 프로젝트 DB(ArchDaily, 월 수백만 방문 추정)로 나뉜다. 국내에서는 AURI·국토연구원·서울연구원 보고서가 무료지만 기관별로 흩어져 있다. 도시계획기사·기술사 시험 수요는 분명히 있지만 응시자 수는 이번에 확인하지 못했다.

### Cited Findings
- **APA PAS:** 단체 구독 $695(JotForm 신청 양식 기준, 시점 불명, 확인 필요)로 PAS Reports·Memo·QuickNotes·리서치 지식베이스를 제공한다. 비회원은 PDF 보고서 1편 $25에 살 수 있고 APA 회원은 무료다([JotForm 양식](https://form.jotform.com/211725310467046), [APA PAS](https://www.planning.org/pas)). 맞춤 조사 'Inquiry Answer Service' 도 있다([APA](https://planning.org/pas)).
- APA 는 2026-07 "AI 가 우리 회사를 바꿨지만 전문성을 대신하지 않았다"는 실무 기고를 실었다. 생성형 AI 로 조닝 코드 초안 쓰기 보고서도 냈다([Planning 2026-07](https://planning.org/planning/2026/jul/ai-changed-our-company-it-didnt-replace-our-expertise/), [APA 보고서](https://planning.org/publications/document/9277441/)).
- **ArchDaily:** 2022년 월 1,790만 독자·2.83억 페이지뷰(위키백과)([Wikipedia](https://en.wikipedia.org/wiki/ArchDaily)). 2025-10~12 Semrush 추정 월 방문 5.64M→4.55M→3.71M으로 줄고 있다([Semrush](https://www.semrush.com/website/archdaily.com/overview/)). 추정치이고 측정 방식이 달라 직접 비교는 안 된다.
- **기획자들의 앱 사용:** Planetizen 2019 설문에서 계획 전용 앱을 매일 쓴다는 응답은 17%, 소셜미디어는 61%였다. r/urbanplanning 은 뉴스·정보원으로 꼽혔다([Planetizen 2019](https://planetizen.com/features/105465-top-planning-apps-2019)). 다국 설문(JAPA)에서도 계획 전용 디지털 도구 사용은 낮았다([APA 블로그](https://planning.org/blog/9295693/multinational-survey-planners-use-of-new-technology/)).
- **국내:** AURI 와 건축·도시연구정보센터(AURIC)가 매년 『건축·도시 연구동향』을 같이 낸다([AURI 2014 PDF](https://www.auri.re.kr/upload/publish/2014_0512.pdf.pdf)). 국토연구원·AURI·서울연구원 보고서를 한 번에 찾는 통합 검색은 이번에 찾지 못했다(국회도서관 [dl.nanet.go.kr](https://dl.nanet.go.kr/detail/KINX2023159990) 이 일부 수록).
- **자격시험:** 도시계획기사 필기 3회차 2025-08-09~09-01, 실기 3회차 2025-11-01~11-21([invione](https://invione.com/jobs/certificate/schedule/1350)). 2025년 국가기술자격 전체 응시자 229만 491명(2026 통계연보)([세계일보 2026-06-25](https://www.segye.com/newsView/20260625505942)). 종목별 숫자는 [큐넷 통계연보 PDF](https://www.q-net.or.kr/qnet/images/banner/2026%20qualification%20statistical%20yearbook%28pdf%29.pdf)에 있으나 이번에 읽지 못했다.
- 다음 카페 "기술사(토목/건축등) 공부의 모든것" 회원 731명 등, 확인된 도시계획 커뮤니티는 작다([cafe.daum.net](https://cafe.daum.net/_c21_/home?grpid=1IT2Q)). 네이버 카페 회원 수는 찾지 못했다.

### Inferences
- **'국책·지자체 연구원 도시계획 보고서 새로 나온 것 모음'**은 맵샷 기존 강점(매일 브리핑, 공공누리 보도자료 수집)과 같은 파이프라인으로 만들 수 있다. 원문은 링크만 걸고 제목·기관·발행일·짧은 소개만 쓴다. 단 각 연구원 사이트의 RSS·robots·이용조건이 확인 필요다. 요약을 LLM 으로 쓰면 6번 비용·검토 규칙을 따른다.
- ArchDaily 형 프로젝트 DB 는 사진 저작권(재호스팅 금지, `constraints.md` 5번) 때문에 1인 무료 서비스로는 어렵다.
- 도시계획기사 기출·개념 정리는 검색 수요가 있을 수 있지만(국가자격) 기출 문제 저작권(산업인력공단)과 기존 수험 사이트·카페와의 경쟁이 있다. 맵샷 사용자(현업)와 수험생이 다르다. 우선순위 낮음, 응시자 수 확인 필요.

### Gaps
- 도시계획기사·도시계획기술사 연간 응시자·합격률: 큐넷 통계연보 종목별 표를 읽지 못했다. 확인 필요.
- 국토연구원·AURI·서울연구원 보고서 RSS 제공 여부와 재게시 조건: 확인 필요.
- APA PAS 현재 가격: 공식 페이지에서 확인하지 못했다.

## 4. 1인 개발로 성공한 니치 도구 (계산기·체크리스트·템플릿)

### Takeaway
건축·계획 실무자용 1인 도구의 검증된 매출 사례는 드물다. 찾은 것은 트러스 계산기(무료→유료, 3개월에 $500 MRR) 같은 일화뿐이다. 국내 건폐율·용적률 계산기는 이미 여러 곳이 무료로 하고 있어 그 자체로는 빈틈이 아니다. 계산기는 유입 장치(SEO)로서 가치가 있고, 행정사법상으로도 "설명표·사칙연산 계산기는 괜찮다"(`constraints.md` 10번)는 안전한 범주다.

### Cited Findings
- 1인 개발자가 DIY·소규모 시공자용 무료 트러스 계산기를 유료로 바꿔 3개월에 약 $500 MRR. 성공 이유를 "유기적 유입이 처음부터 있었다"고 했다([Indie Hackers](https://www.indiehackers.com/post/converting-a-forgotten-free-tool-into-500-mrr-after-3-months-acdc60d00a)). 일화 1건이라 기준점은 아니다.
- 현업 건축가가 코딩 없이 만든 RenderArchi: 지역 건축가 인맥부터 팔아 전환율 7.1%를 냈다고 했다(본인 주장)([Indie Hackers](https://www.indiehackers.com/post/from-architect-to-indie-hacker-how-i-built-my-first-saas-with-zero-code-and-hit-7-1-conversion-i7Rnlu1YqvZBTzhRdIEv)).
- 국내 건폐율·용적률 웹 계산기는 이미 여럿이다: hometax-go.kr(용도지역별 한도표 포함), glasswallet.com, tools.devcomma.com(최대 연면적 역산), 부동산계산기.com([hometax-go.kr](https://hometax-go.kr/calc/salary-utility/building-coverage/), [glasswallet](https://glasswallet.com/calculate/floor-area-ratio), [devcomma](https://tools.devcomma.com/calculators/floor-area-ratio), [부동산계산기.com](https://xn--989a00af8jnslv3dba.com/wiki/%EA%B1%B4%ED%8F%90%EC%9C%A8)). 대부분 부동산 일반인 대상이다.
- 마이다스캐드는 건축 법규 해설 글을 아카이브로 올려 둔다(소프트웨어 회사의 콘텐츠 마케팅)([midascad](https://www.midascad.com/cad_archive/buildinglaws-7)).

### Inferences
- 일반인용 건폐율 계산기는 포화다. 실무자용으로 빈 곳은 **법정 산식이 복잡하고 실수가 잦은 계산**일 가능성이 있다. 예: 면적표(층별 바닥면적·용적률 산정용 연면적 제외 항목 정리), 주차대수 산정(시설면적당 대수, 조례별 차이), 조경면적, 일조 사선 높이 제한. 모두 브라우저에서만 도는 정적 페이지로 만들 수 있다(서버 비용 0, 위치 수집 없음, LLM 불필요).
- 위험: 조례별 숫자가 틀리면 신뢰를 잃는다. `constraints.md` 10번에 따라 "정확·보장" 문구를 쓰지 않고, 숫자마다 조례 원문 링크와 기준일을 단다. 사용자가 계수를 고칠 수 있게 하면 오류 책임이 줄어든다.
- 이런 계산기 수요가 실무자 사이에 실제로 있는지는 이번에 확인하지 못했다. 엑셀 양식으로 사내에서 해결하고 있을 가능성이 크다(추정).

### Gaps
- 국내 실무자용 면적표·주차대수 계산 도구의 존재 여부와 사용량: 찾지 못했다. 확인 필요(네이버 카페·건축사 커뮤니티 질문 빈도로 확인 가능).
- 건축·계획 분야 1인 SaaS 의 검증된 매출 사례: Indie Hackers 일부 글은 유료라 읽지 못했다.

## 5. 한국 도입 현황과 남은 빈틈, 맵샷 후보 판정

### Takeaway
국내에는 해외 도구의 상당수가 이미 공공(서울도시계획포털, 토지이음, AURI)이나 스타트업(랜드북, 빌드잇, 머대노)으로 들어와 있다. 남은 빈틈은 "흩어진 공공 텍스트 자료를 실무자가 찾기 쉽게 묶는 것"이다. 맵샷 한계 안에서 해 볼 만한 것은 (1) 해석례 조문별 색인, (2) 연구원 보고서 새 소식 모음, (3) 실무 계산기 정적 페이지 정도다. 모두 원문 재게시 조건 확인이 먼저다.

### Cited Findings
- 서울은 열람공고 알림을 무료로 하고 61만 명(2022년)이 포털을 썼다([서울시 2022-11-23](https://mediahub.seoul.go.kr/archives/2006236)). 전국 단위 알림은 찾지 못했다.
- 법규 사전 검토는 대기업 사내 실증(희림, 2026-04)과 건축사사무소 서비스(머대노, 2026-09, 부산 강서구 시범)가 나와 있다([다음/뉴스](https://v.daum.net/v/20260422094100773), [머니투데이](https://www.mt.co.kr/tech/2026/09/30/2026093008555278385)).
- 해석례는 AURI 가 책(「해석례로 읽는 건축법 2024」)으로 묶었고, 개인 블로그가 1947~2026 질의회신을 모으고 있다([AURI](https://brb.auri.re.kr/main/file/lawmaking2.pdf), [qnaqc.co.kr](https://qnaqc.co.kr/%ea%b1%b4%ec%b6%95%eb%b2%95%ec%9d%bc%ed%83%80%eb%b0%95%ec%82%ac%ec%9d%98-%ec%a7%88%ec%9d%98%ed%9a%8c%ec%8b%a0-%eb%aa%a8%ec%9d%8c%ec%a7%9119472026_%eb%b8%94%eb%a1%9c%ea%b7%b8/)).
- 공공 건축 설계공모 공고는 kira.or.kr 게시판에 기관별로 모여 있다(입찰과 성격이 겹침)([kira.or.kr](https://www.kira.or.kr/jsp/main/03/01_01.jsp)).

### Inferences — 후보별 판정 (맵샷 한계 기준)

| 후보 | 해외·국내 근거 | 과금 | 인프라 비용 | 위치 | 변호사법·행정사법 | 애드센스(LLM 대량) | 판정 |
|---|---|---|---|---|---|---|---|
| 법규 AI 채팅(질문하면 답) | Zoneomics Bassett, UpCodes Copilot, 머대노 | 무료면 OK | LLM 호출이 사용자 수에 비례 → 비용 증가 | 주소 입력 시 걸림 | **걸림**(개별 질의 답변 = 업) | 답변 페이지 색인 시 걸림 | **하지 않음** |
| 해석례·질의회신 조문별 색인 | AURI 「해석례로 읽는 건축법」, 개인 모음 블로그 | 불필요 | 정적 페이지, 0 | 없음 | 개별 답변 아님, 원문 링크 | 사람이 고른 페이지면 OK | **유력.** 원문 재게시 조건 확인 필요 |
| 연구원·국책 보고서 새 소식 | APA PAS(유료) 대비 국내는 무료·분산 | 불필요 | 기존 수집 배치 재사용 | 없음 | 해당 없음 | 제목·링크 중심이면 OK | **유력.** RSS·robots 확인 필요 |
| 실무 계산기(면적표·주차대수·조경) | 트러스 계산기 일화, 국내 일반인용 계산기 포화 | 불필요 | 0(브라우저 계산) | 없음 | 사칙연산 계산기는 괜찮음(10번) | 사람이 만든 도구면 OK | **가능.** 실무 수요 확인 필요 |
| 전국 열람공고·공청회 모음 | 서울 알림(3개 구), 토지이음 공람 | 불필요 | 수집 배치 | 지역 선택은 위치정보 아님 | 해당 없음 | OK | **보류.** 토지이음이 이미 하면 11번에 걸림, 입찰 모음과 성격 비슷 |
| 주민 의견 접수 도구 | EngagementHQ 850+ 기관, 견적제 | B2G | 저장·관리 | — | — | — | **하지 않음**(손님이 다름) |
| 프로젝트 사례 DB(ArchDaily 형) | 월 수백만 방문(추정) | 불필요 | 이미지 저장 | 없음 | 해당 없음 | OK | **하지 않음**(사진 저작권, 1인 운영량) |
| 도시계획기사 기출 정리 | 국가자격 응시 수요(종목별 수 미확인) | 불필요 | 0 | 없음 | 해당 없음 | OK | **낮음**(문제 저작권, 사용자층 다름) |

- 세 유력 후보는 모두 "공공 텍스트를 찾기 쉽게"라는 같은 성격이다. 맵샷의 도시뉴스 브리핑과 같은 사람(현업)이 같은 이유(매일 확인)로 쓸 수 있어 체류시간 목표(`constraints.md` 4번)와 맞는다.
- 반대로, 해외에서 돈이 된 것(조닝 데이터 API, 참여 플랫폼)은 B2B/B2G 과금 모델이라 맵샷이 따라갈 이유가 없다.

### Gaps
- 국내 실무자가 위 후보를 실제로 원하는지 직접 근거(커뮤니티 질문, 검색량)는 이번에 없다. 네이버 키워드 도구로 "질의회신", "주차대수 산정", "용적률 산정 제외" 검색량을 재 볼 것. 확인 필요.
- 법제처 법령해석례·국토부 질의회신·연구원 보고서의 재게시·요약 허용 범위(공공누리 유형): 확인 필요.
