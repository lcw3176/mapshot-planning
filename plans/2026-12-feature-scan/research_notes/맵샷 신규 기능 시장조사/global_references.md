# 해외 레퍼런스: 건축·도시계획·조경 실무자/학생용 대지·맥락 데이터 제품

조사일: 2026-12-14. 웹 검색과 페이지 조회로 확인했다(도구 호출 약 17회). 가격·투자 수치는 **출처의 작성 시점 기준**이고, 대부분 제3자 비교 페이지라 현재와 다를 수 있다. 공식 페이지로 확인하지 못한 수치는 `확인 필요`로 표시했다.
공식 페이지 직접 조회 결과: cadmapper.com/pricing은 404, planningalerts.org.au는 403이 나서 검색 결과 요약과 공식 하위 페이지 인용으로 대신했다. placemaker.io는 "도메인 판매 중" 안내 페이지만 나왔다.

---

## 1. 기본도(CAD/3D) 추출 도구: CADMapper와 비슷한 제품들

### Takeaway
이 분야는 거의 모두 **OSM(오픈스트리트맵) 데이터**로 만든다. 공통 수익 구조는 "작은 면적이나 일부 도시는 무료, 넓은 면적·고급 포맷·3D는 건당 결제"다. 월 구독보다 **건당(파일·도시당) 소액 결제**가 대부분이다. 가장 많이 나오는 불만은 OSM 건물이 빠져 있거나 높이가 없다는 점이다.

### Cited Findings
**CADMapper**
- 1 km²까지는 가입하면 무료, 100 km²까지는 유료. 유료 가격은 앱 안에서만 보여 주고 공개하지 않는다. 학술(학교) 이메일 할인이 있다. 데이터는 OSM·NASA·USGS. 포맷은 DXF/SKP/3DM/3DS이고 DWG는 없다. 대도시 200여 곳의 가로망은 가입 없이 무료다. (2026-08 확인 기준) — [schwarzplan.eu 비교](https://schwarzplan.eu/en/cadmapper-alternatives/)
- 2018년 보도 기준 가격은 약 6 km² US$9, 최대 약 100 km² US$63. 오래된 수치라 현재 가격과 다를 수 있다. — [Fabbaloo 2018](https://www.fabbaloo.com/2018/12/the-amazing-cadmapper)
- 경쟁사 페이지는 "1 km² 무료, 이후 $6–$65"라고 적었다. 경쟁사 주장이므로 `확인 필요`. — [mantle.place 비교](https://mantle.place/compare/cadmapper)
- 불만 1: 최근 건물이 빠지고 높이가 없거나 대략적이다. — [arch2o 가이드](https://www.arch2o.com/cad-mapper-free-cad-files-of-any-area-in-the-world/)
- 불만 2: 아테네 도심 사례에서 건물 대부분의 높이 값이 없어 표준 높이로 돌출됐다. — [ResearchGate 그림](https://www.researchgate.net/figure/Cadmapper-model-for-an-area-in-the-centre-of-Athens-Most-buildings-are-missing-building_fig1_369532207)
- 불만 3: 넓은 영역은 OSM 파일을 직접 받아 Grasshopper용 Elk로 처리하라는 실무자 조언이 있다. — [Archinect 포럼](https://archinect.com/forum/thread/103264162/manhattan-cad-file)

**OSM 기반 대체 도구들** (모두 [schwarzplan.eu 비교, 2026-08 확인](https://schwarzplan.eu/en/cadmapper-alternatives/). 비교 페이지를 쓴 schwarzplan 자신도 판매자라는 점을 감안할 것)
- **swzpln.de**: 무료, 가입 없음, 오픈소스(AGPL-3.0). **브라우저 안에서(클라이언트) 생성**한다. SVG/PDF/DXF/IFC/OBJ로 내보낸다. 수업 과제·스케치용이다.
- **CAD Atlas**: 약 1 km²까지 가입 없이 무료. **대학 이메일을 인증한 학생은 무료**. 그 이상은 km²당 과금(금액은 공개 안 함). 데이터는 OSM·Overture·정부 지적·NASA/ESA 표고. DWG/SKP/3DM 등 포맷이 가장 많다.
- **mapacad.com**: 도시 단위로 판다(도시당 €1–€15, 3D €20). 437개 도시, DWG 전용, 지형은 없다. 재판매는 금지.
- **figuregrounds.com**: 도면당 €9.50, 200여 개 도시, DWG+PDF, 상업 이용 허용.
- **schwarzplan.eu**: 보통 도면당 €10, 무료 도면 53개. 독일 134개 묶음 €39, 전체 이용권 €99(1회 결제). 인쇄용으로 다듬은 도면(축척 고정, 레이어 정리)이 강점이다. 독일은 공식 지적 데이터를 쓴다. 인쇄·웹 게재 확장 라이선스는 도면당 +€20.
- OSM 데이터는 ODbL 라이선스라 출처 표기와 동일조건 공유 의무가 붙는다. — [같은 출처](https://schwarzplan.eu/en/cadmapper-alternatives/)
- OSM 건물 데이터는 "건물이 있는 곳"이 아니라 "입력하는 사람(매퍼)이 있는 곳"을 따라 채워진다. 동네 전체가 빠진 사례가 있다. — [spatialworkflow](https://www.spatialworkflow.io/osm-buildings-missing/), [OSM help](https://help.openstreetmap.org/questions/85717/missing-buildings-on-maps)

**Placemaker**
- placemaker.io를 조회하니 "도메인 판매 가능" 안내만 나왔다. 서비스를 접었거나 도메인을 옮긴 것으로 보이며 `확인 필요`. — [placemaker.io 조회 결과](https://www.placemaker.io/pricing)

### Inferences
- 돈을 내게 만드는 것은 "데이터 자체"가 아니다. **정리 노동**(레이어 정리, 인쇄용 축척, DWG 변환, 넓은 면적)과 **시간 절약**이다. schwarzplan의 €99 전체 이용권과 mapacad의 도시당 €1–15 가격이 보여 주듯, 학생·소규모 사무소 대상 가격대는 **1만~2만 원대 건당 결제**에 몰려 있다.
- "학생 무료/할인 + 실무자 유료"는 CADMapper와 CAD Atlas에서 되풀이되는 구조다.
- swzpln.de처럼 **서버 없이 브라우저에서 생성**하는 도구도 존재한다. 맵샷의 "서버 이미지 생성 불가" 제약과 같은 구조다. 다만 지도 SDK 화면이 아니라 **벡터 오픈데이터**를 브라우저에서 그리는 방식이라는 점이 다르다.
- 한국에서는 OSM 건물 데이터가 약하다(과제 전제). 그래서 OSM 기반 도구를 그대로 따라 하기 어렵다. 대신 국토교통부 **GIS건물통합정보(SHP, 무료)**가 공공데이터포털에 있다([data.go.kr](https://www.data.go.kr/data/15029175/standard.do?format=md)). 이것이 OSM 건물 대신 쓸 수 있는 후보다. 이 데이터를 맵샷 화면에서 벡터 레이어로 쓰거나 DXF로 내보내는 데 라이선스 제약이 없는지는 `확인 필요`(공공누리 유형 확인 필요).

### Gaps
- CADMapper의 현재(2026-12) 가격과 이용자 수: 공식 가격 페이지가 404였다.
- Plasne, Equator: 검색에서 신뢰할 만한 자료를 찾지 못했다. Equator는 학습 지식상 "주소→CAD/3D 도면" 도구이고 월 구독제로 알고 있으나 `확인 필요`.
- Blender GIS(무료 오픈소스 Blender 애드온, OSM·SRTM 사용)와 Elk(Grasshopper용 무료 OSM 플러그인)의 무료 여부는 학습 지식 기반이라 `확인 필요`. 이용자 수 자료는 없다.
- Reddit 원문 반응은 검색에 잡히지 않았다. 불만 사항은 블로그·포럼·논문 그림으로 대신했다.

---

## 2. 대지분석·사업성 검토 SaaS

### Takeaway
고가 B2B 구독(월 $59~$250+/석, 또는 연 $8,000~$15,000+)이 주류이고, 사는 쪽은 개발사·대형 설계사무소다. 돈을 내게 만드는 기능은 **필지·용도지역 데이터 + 즉시 배치/사업성 계산**의 결합이다. 데이터는 대부분 각국 정부 필지·용도지역 데이터를 사서 쓰거나 직접 정규화한 것이다. 1인·무료 서비스가 직접 따라 할 영역은 아니다. 다만 **필지 조회 무료 + 소액 Pro**를 내건 Regrid는 참고할 만하다.

### Cited Findings
**Archistar (호주)**
- 투자 합계는 출처마다 다르다. CB Insights는 $20.84M/6라운드(최근 2024-06 Series B-II $3.3M), Caplight는 $12.88M, 또 다른 출처는 누적 $31M이다. — [CB Insights](https://www.cbinsights.com/company/archistar/financials), [Business News Australia](https://www.businessnewsaustralia.com/articles/nab--airtree-and-more-back--11m-raise-for-proptech-archistar.html)
- Series A $6M은 AirTree가 주도했다. — [PR Newswire](https://prnewswire.com/in/news-releases/bluechip-backed-generative-design-platform-archistar-secures-a-6m-series-a-investment-led-by-airtree-ventures-877491171.html)
- 2025-07에 캘리포니아에서 허가 자동검토 'eCheck'를 출시했다(산불 피해 재건축부터 적용). 2025년 매출 $6.7M은 제3자 추정이라 `확인 필요`. "이용자 10만+"도 집계 사이트 주장이라 `확인 필요`. — [GetLatka](https://getlatka.com/companies/archistar.ai), [oztech](https://oztech.pages.dev/company/archistar.ai)
- 가격은 공개하지 않는다(문의형). — [Capterra](https://www.capterra.com/p/213621/Archistar/)

**Autodesk Forma (구 Spacemaker)**
- Autodesk가 2020-11에 Spacemaker를 $240M에 인수했다(그 전 Series A $25M). — [CB Insights](https://www.cbinsights.com/company/spacemaker), [dailydropout](https://www.dailydropout.fyi/startup/spacemaker)
- 가격은 출처마다 다르다: 월 $59부터 / 월 $85·연 $700 / 월 $185·연 $1,500. AEC Collection 번들은 월 $430·연 $3,430이고 30일 무료 체험이 있다. `확인 필요` — [aibimtool](https://aibimtool.com/blog/autodesk-forma-pricing), [aec+tech](https://www.aecplustech.com/tools/autodesk-forma)

**TestFit**
- 2020 시드 $2M, 2022-07 Series A $20M(Parkway VC 주도, Prologis Ventures 참여). — [startuply](https://startuply.vc/startup/testfit-1ymolr), [Bounce Watch](https://bouncewatch.com/company/testfit)
- 가격은 출처마다 다르다: Urban Planner $75–100/월, Parking Solver $195/월, Site Solver 연 $8,000–$15,000+. `확인 필요` — [slashdot](https://slashdot.org/software/p/TestFit/alternatives)

**Giraffe (호주)**
- 2018 설립. 확인된 투자는 2020-04 Startmate 약 $74K뿐이다. — [PitchBook](https://pitchbook.com/profiles/company/471622-42)
- 가격 $250/사용자/월은 출처가 하나뿐이라 `확인 필요`. — [slashdot](https://slashdot.org/software/p/TestFit/alternatives)

**Snaptrude, Hypar**
- Snaptrude: 개인 $60/월, 조직 $100/월 등 출처마다 다르다. `확인 필요` — [nomic.ai](https://www.nomic.ai/compare/snaptrude-alternatives)
- Hypar: 개인 약 $25/월이라는 출처와, 고객 프로젝트에는 Professional $100/월이 필요하다는 출처가 엇갈린다. `확인 필요` — [bimtoolshub](https://bimtoolshub.com/hypar)

**필지·용도지역 데이터 (미국·영국)**
- **Regrid (미국)**: Starter 무료(하루 25건 조회, 내보내기 없음) → Pro $10/월·$100/년(하루 1,000건, 홍수·습지·표고 레이어, 모바일 앱) → Team $20/사용자/월. API는 약 $375/월부터, 전국 벌크 데이터는 연 $25K–$65K. — [scoutdata](https://scoutdata.com/guides/regrid-pricing), [watchdogindex](https://www.watchdogindex.com/pricing/regrid)
- **LandTech/LandInsight (영국)**: 좌석이 아니라 **조회량**으로 등급을 나눈다. Starter는 소유자 조회 월 100건·인허가 조회 월 25건, Pro는 300건·무제한. G-Cloud 등재가는 라이선스당 연 £2,500–£6,000. 투자는 2021 Series A £42M 등이며 총액 $50–100M(Dealroom). — [land.tech](https://land.tech/pricing/landinsight/starter), [G-Cloud](https://www.applytosupply.digitalmarketplace.service.gov.uk/g-cloud/services/595409603965228), [Dealroom](https://dealroom.co/companies/landtech/)
- **Searchland (영국)**: Standard는 연간 결제 시 라이선스당 £195/월부터, 최소 12개월 약정. Pro/MAX는 문의형. — [searchland.co.uk/pricing](https://searchland.co.uk/pricing)
- **Zoneomics**: Essentials $92/월(조회 25건 + 용도지역 리포트 1건), 상위 $279/월. 다른 출처는 리포트 1건 $870, 연간 플랜 $594/월이라고 해 엇갈린다. `확인 필요` — [plotdaily](https://plotdaily.com/stories/zoneomics-makes-zoning-data-searchable-at-scale), [zonable](https://zonable.com/zoning-report-companies-compared)
- **Gridics**: 공개 가격표가 없다. 개발 타당성 리포트 $1,499/필지, 용도지역 리포트 약 $999/필지라는 보고가 있다. `확인 필요` — [zonable](https://zonable.com/how-much-does-a-zoning-report-cost)
- **Deepblocks**: 미국 도시 대상 3D 매싱 + 사업성 계산, 월 $99.99부터. `확인 필요` — [guideflow](https://www.guideflow.com/blog/urban-planning-software)
- **UrbanFootprint**: 가격은 공개하지 않는다. 투자 정보는 찾지 못했다. — [guideflow](https://www.guideflow.com/blog/urban-planning-software)

### Inferences
- 이 범주에서 돈을 내게 만드는 기능은 "**이 땅에 뭘 얼마나 지을 수 있나**"에 대한 즉답(용도지역·건폐율·용적률 → 볼륨 → 사업성)이다. 구매자는 개발사·투자자이고, 학생은 거의 대상이 아니다.
- 자주 보이는 무료 훅은 **필지 조회**(Regrid 하루 25건, LandInsight Starter의 조회 한도)다. 과금은 **조회량·내보내기·프리미엄 레이어**에 건다. "조회는 무료, 내보내기·대량은 유료"가 반복되는 경계선이다.
- 단건 리포트 판매(Zoneomics·Gridics, 필지당 $870–$1,499)도 하나의 모델이다. 한국에서는 토지이음(eum.go.kr)의 토지이용계획확인원이 무료라서 단순 용도지역 리포트로는 값을 받기 어렵다는 추정이다(`확인 필요`: 토지이음 API 이용 조건).
- 한국 대응 데이터 후보: 연속지적도·용도지역(브이월드/국가공간정보포털), 건축물대장(건축HUB), GIS건물통합정보. 모두 공공 데이터다. 맵샷의 "지도 SDK 기반 기능은 과금 불가" 제약은 **지도 SDK 밖의 공공 데이터로 만든 산출물**에는 해당하지 않을 수 있다. 다만 각 데이터의 공공누리 유형과 상업적 이용 조건은 `확인 필요`.

### Gaps
- Prophetic: 검색 결과가 없다. 제품 실체·가격 모두 `확인 필요`.
- Snaptrude·Hypar 투자 정보, Giraffe 이용자 수: 신뢰할 만한 출처를 찾지 못했다.
- G2/Capterra 사용자 후기 원문(칭찬·불만)은 시간 제약으로 조회하지 못했다.

---

## 3. 발표용·다이어그램 지도 도구

### Takeaway
Felt 같은 협업 지도 SaaS는 **좌석 과금 + 개발자 플랫폼 부가 상품**으로 간다. 학생·디자이너가 많이 쓰는 스타일 지도(Snazzy Maps, prettymaps 등)는 무료이거나 오픈소스로, 직접 수익이 거의 없는 구조로 알려져 있다. 단, 이 부분은 이번에 출처로 확인하지 못했다.

### Cited Findings
- **Felt**: 2021-03 설립. 2021년 $4.5M, 2022 Series A $15M, 2025년 $15M 추가 조달(보도 제목 기준, 원문 미확인). — [Wikipedia](https://en.wikipedia.org/wiki/Felt_(GIS_company))
- Felt의 새 가격: 추가 좌석 $49/월(월간 결제 시 $59). 비영리 30% 할인. 개발자용 Platform은 유료 플랜에서 3개월 무료, 이후 $1,000/월(연간). — [Felt 블로그](https://felt.com/blog/felts-new-pricing)
- 예전 제3자 자료는 무료 플랜(편집자 3명, 월 조회 5,000~10,000회), Team $199/월, Business $599/월이라고 적었다. 오래된 자료일 수 있다. — [makerstack](https://makerstack.co/reviews/felt-review/), [nerdisa](https://nerdisa.com/felt)

### Inferences
- Felt도 무료 개인 사용 → 팀 좌석 과금으로 넘어갔다. 지도 시각화 자체를 개인에게 팔기는 어렵고, **팀 협업·데이터 업로드·임베드**에서 돈이 나온다.
- 맵샷은 지도 SDK 화면을 유료화할 수 없다. 그래서 이 범주에서 가져올 수 있는 것은 "**스타일 프리셋(흑백·저채도·대지 강조)과 범례·축척·방위 자동 배치**" 같은 무료 훅 기능이다. Google/Kakao/Naver 지도 스타일 커스터마이징의 약관 허용 범위는 `확인 필요`.

### Gaps
- Mapbox Studio 무료 한도(학습 지식상 웹 지도 로드 월 50,000회 무료), Snazzy Maps 수익 모델, prettymaps GitHub 스타 수, Figma 지도 플러그인 이용자 수: 이번 검색에서 출처를 확보하지 못했다. 모두 `확인 필요`.
- "ArchDaily식 대지분석 다이어그램" 전용 도구는 검색하지 못했다. 실무에서는 일러스트레이터·포토샵 템플릿 판매(Gumroad 등)가 대체한다는 추정이며 `확인 필요`.

---

## 4. 인허가·도시계획 정보 알림 서비스

### Takeaway
PlanningAlerts(호주)는 **개인은 무료 이메일 알림 + 기부, 상업 이용자는 고가 API 구독**으로 굴러가는 비영리 모델이다. 영국은 LandInsight·Searchland가 인허가(planning application) 조회를 유료 등급의 핵심 한도로 쓴다. 맵샷의 "도시계획 뉴스 브리핑"과 가장 가까운 해외 모델이다.

### Cited Findings
- **PlanningAlerts**: OpenAustralia Foundation(비영리)이 운영한다. API는 비상업용 무료 'Community Plan'과 상업용 **AUD $3,850 + GST/월**(하루 5,000건 요청)으로 나뉜다. — [PlanningAlerts API](https://www.planningalerts.org.au/api/howto)
- 2019년 상업 API 요금은 월 $2,499(GST 별도). 2023년 기준 상업 구독자는 **5곳**. — [2019 계약서](https://oaf.org.au/wp-content/uploads/2019/06/PlanningAlerts-API-Supply-Agreement.pdf), [2023 OAF 검토 서한](https://oaf.org.au/wp-content/uploads/2023/11/20231116_Finalisation-Letter_OpenAustralia-Foundation-Limited_redacted-1.pdf)
- 2023-11-16부터 기부금 세액공제가 안 된다. — [donate.planningalerts.org.au](https://donate.planningalerts.org.au/)
- 제3자가 "상업 API $199/월부터"라고 적었으나 공식 가격과 맞지 않는다. `확인 필요` — [auo.com.au](https://auo.com.au/blog/free-australian-business-apis)
- LandInsight Starter는 인허가 조회를 월 25건으로 제한하고, Pro는 무제한이다. — [land.tech](https://land.tech/pricing/landinsight/starter)

### Inferences
- 패턴: **공공 인허가 데이터를 모아 지역 반경 알림으로 무료 제공 → 그 데이터를 원하는 기업에 API로 판매.** 상업 고객이 5곳뿐이어도 월 AUD 3,850 × 5 ≈ 월 AUD 19,000 규모다(단순 계산 추정). 운영 단체의 유지비를 크게 받쳐 주는 수준으로 보인다.
- 맵샷에 옮긴다면: 이미 있는 뉴스 브리핑(나라장터 입찰 꼭지 포함)을 "**내 관심 지역·키워드 알림**"으로 넓히는 것이 무료 훅 후보다. 인프라 비용 없이 하려면 이메일 발송 무료 한도와 Slack/카카오 채널 등 발송 채널 비용을 `확인 필요`.
- 한국 대응 데이터: 세움터 건축 인허가 정보(공공데이터포털), 토지이음 고시 정보, 나라장터. 재배포 조건은 `확인 필요`.

### Gaps
- PlanningAlerts 구독자 수, UK Planning Finder 가격: 공식 페이지가 403이었고 검색 결과에도 없었다.

---

## 5. 커뮤니티·채용·교육

### Takeaway
건축 매체의 확인된 직접 수익원은 **유료 채용 공고**다. 맵샷의 트래픽 규모에서는 광고 외 보조 수익 후보로 참고할 정도다.

### Cited Findings
- **Archinect 채용 공고**: 기본 $125/건, 노출 강화 $255, 2주 상단 고정 $380. 무료 공고는 없다. 2025년 제3자 자료는 $95–$350이었으므로 그 사이 가격이 올랐을 수 있다. — [Archinect 공고 등록](https://archinect.com/add_job/submit), [betterteam](https://www.betterteam.com/archinect)

### Inferences
- 채용 공고 유료화는 "업계 사람이 매일 오는 이유(뉴스·자료)"가 먼저 있어야 성립한다. 맵샷의 일일 브리핑 열람자 수가 공고 판매를 받쳐 줄 수 있는지는 내부 지표로 판단해야 한다(`확인 필요`).

### Gaps
- ArchDaily 수익 구조(광고·제품 카탈로그·Plataforma Networks 규모), Planetizen은 범위상 생략했다.

---

## 6. 종합: 반복되는 패턴과 맵샷 적용 가능성

### Takeaway
(1) **무료 훅**은 "작은 범위 무료 조회/추출"(1 km² 무료, 하루 25건, 무료 도면 53개, 개인 알림 무료)이다. (2) **유료 전환 지점**은 넓은 면적·대량·내보내기 포맷(DWG)·인쇄용 정리·API·팀 좌석이다. (3) 학생·소규모 대상은 **건당 소액 결제**(€1–€15, $6–$65), 기업 대상은 **연 구독**($700–$25,000+)이다. 맵샷이 따라 할 수 있는 유료 후보는 지도 SDK 화면이 아니라 **공공 벡터 데이터로 만든 산출물**(DXF 대지 기본도, 지적·용도지역 오버레이)과 **알림·API** 쪽에 있다.

### Cited Findings
| 제품 | 무료 훅 | 돈 받는 지점 | 데이터 | 한국 대응 |
|---|---|---|---|---|
| CADMapper | 1 km² 무료, 도시 가로망 무료 | 100 km²까지 건당 결제, 학생 할인 | OSM·NASA·USGS (오픈) | OSM 건물 약함 → GIS건물통합정보 |
| CAD Atlas | 1 km² 무가입, 학생 무료 | km²당 과금 | OSM·Overture·지적·표고 | 연속지적도·DEM `확인 필요` |
| schwarzplan / mapacad / figuregrounds | 무료 도면 53개 | 도면당 €1–15, 전체 €99 | OSM(+독일 공식 지적) | 동일 |
| Regrid | 하루 25건 조회 | Pro $10/월, API·벌크 | 미국 카운티 필지(정부 데이터 정규화) | 연속지적도(브이월드) |
| LandInsight / Searchland | 제한된 조회 | 연 £2,500–6,000 / £195/월~ | 영국 토지등기·인허가 | 건축물대장·세움터 |
| PlanningAlerts | 개인 알림 무료 | 상업 API AUD 3,850/월 | 지자체 인허가 공개 데이터 | 세움터·토지이음 고시 |
| Felt | (예전) 무료 플랜 | 좌석 $49/월, Platform $1,000/월 | 사용자 업로드 + 베이스맵 | 해당 없음 |
| Forma / TestFit / Archistar | 체험판 | 월 $59~$250/석, 연 $8K+ | 필지·용도지역·3D 도시모델 | 1인 운영으로는 범위 밖 |

출처는 위 1~5절의 각 항목 링크 참고.

### Inferences
- **오픈데이터 기반 vs 라이선스 지도 기반**: 유료화에 성공한 추출 도구는 전부 오픈데이터(OSM·정부 데이터) 위에 있다. Google/Mapbox 같은 라이선스 지도 이미지를 파는 곳은 찾지 못했다. 맵샷의 "SDK 기반 기능 과금 불가" 제약은 해외에서도 같은 구도다. 결국 **유료화하려면 데이터 원천을 공공 벡터 데이터로 옮겨야 한다**는 추론이다.
- **맵샷에 맞는 후보 (1인·무료 티어·서버 이미지 생성 불가 조건)**:
  1. 공공 데이터(GIS건물통합정보·연속지적도)를 **브라우저에서 DXF로 변환**하는 기능. swzpln.de가 이미 클라이언트 생성 방식을 쓰고 있다. 작은 반경은 무료, 넓은 반경·레이어 정리본은 건당 소액 결제를 검토할 수 있다. 공공누리 조건과, 원본 SHP를 어디서 서빙할지(정적 호스팅 무료 한도)는 `확인 필요`.
  2. 브리핑을 **관심 지역·키워드 알림**으로 확장. PlanningAlerts 모델이고, 개인은 무료로 둔다.
  3. **학생 인증 무료 / 실무자 유료** 구분. CADMapper와 CAD Atlas에서 반복되는 패턴이다.
- **피할 것**: 대지분석 SaaS(Forma·TestFit류)는 투자 수천만 달러 규모의 경쟁이라 1인 운영으로는 맞지 않는다. 단건 용도지역 리포트는 한국에서 토지이음이 무료라 값을 받기 어렵다는 추정이다.

### Gaps
- 각 제품의 실제 유료 전환율·매출은 거의 공개돼 있지 않다(Archistar 매출도 제3자 추정뿐).
- 한국 공공 공간데이터(연속지적도, GIS건물통합정보, 브이월드 3D)의 상업적 재가공·판매 허용 범위는 확인하지 못했다. 이 부분이 맵샷 유료화 가능성의 핵심 선결 조건이다.
- 국내 경쟁 서비스(예: 국내 CAD 지형도 판매 사이트)는 이번 범위(해외)에서 제외했다.
