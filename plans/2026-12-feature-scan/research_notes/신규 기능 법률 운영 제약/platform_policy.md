# 신규 기능의 플랫폼 정책 제약 (지도 SDK 약관 · 애드센스 · 검색엔진 · Cloudflare)

> 2026-12-14 조사. 대상 기능: ① 범위 공공자료 링크 패널 ② 같은 범위 지적·건물 DXF/SVG ③ 템플릿 위 축척 막대·방위·출처 줄 ④ 지자체×용도지역 규제 설명 정적 페이지(LLM 일부 생성, 애드센스).
> 기존 조항 인용(카카오 운영정책 제5조, 네이버 Maps 약관 제7조, 브이월드 제13·19·20조)은 `plans/2026-11-map-generation/reports/지도 이미지 생성 약관 검토.md` 에서 이미 원문 확인한 것을 다시 쓴다. 이번에 새로 연 원문은 열람일 2026-12-14.
> 분류: **명확한 금지** = 조항 문언이 그 행위를 직접 막음 / **해석상 위험** = 문언이 걸칠 수 있고 공식 답이 없음 / **문제 없음** = 걸리는 조항을 찾지 못함 또는 허용 근거 있음.

## 요약 분류표

| 기능 | 카카오 | 네이버 | 구글 | 브이월드 | 애드센스·검색 | Cloudflare |
|---|---|---|---|---|---|---|
| ① 공공자료 링크 패널 | 문제 없음 | 문제 없음 | **해석상 위험**(§3.2.3(e)(iii) "link a Google Map to non-Google Maps Content") | 문제 없음 | 문제 없음(패널 옆 광고 배치만 주의) | 문제 없음 |
| ② 범위 DXF/SVG 무료 | 해석상 위험(낮음) | 해석상 위험(낮음) | **해석상 위험(높음)** §3.2.3(e)(iii), 홍보 문구에 따라 (c) | 지도 API를 피커로만 쓰면 문제 없음. 데이터는 파일 경로(별도 노트) | 다운로드 버튼 페이지 광고 = 해석상 위험 | **조각 파일 수 2만 개 한도**, R2 10GB 한도 |
| ② 유료화 | **해석상 위험(높음)** "API 활용 기능 별도 과금" | 해석상 위험 | 해석상 위험(높음) | 영리 허용(제20조③), 데이터 라이선스는 별도 | — | — |
| ③ 축척·방위·출처 HTML | 문제 없음(로고·저작권 가리지 않을 때) | 문제 없음(동일) | 문제 없음에 가까움. 구글은 SDK 기본 scaleControl 사용 권장 | 문제 없음 | — | — |
| ④ 규제 설명 수천 페이지 | — | — | — | — | **해석상 위험(높음) — 검토 없이 내면 명확한 금지에 가까움**: AdSense "자동 생성 콘텐츠에 검토 없이 광고 금지", Google 스팸 "scaled content abuse"·"doorway abuse" | Pages 2만 파일 한도 |

---

## 1. 카카오맵 API: 범위 피커로만 쓰고 다른 데이터를 주는 것, 과금, 오버레이·축척·저작권 표시

### Takeaway
카카오는 "API 활용 기능에 별도 과금"만 금지한다. 카카오 지도를 범위 고르는 데만 쓰고 비카카오 데이터를 **무료로** 주는 것은 걸리는 조항을 찾지 못했다(문제 없음~낮은 위험). **유료로** 주면 "카카오 지도 위에서 고른 범위로 만든 결과물에 돈을 받는다"는 점에서 해석상 위험이 높다. 오버레이는 로고·저작권(CI)을 가리지 않으면 된다. 2026-11 공지는 내부 리소스 직접 호출·저장 금지이며 오버레이·피커와는 무관하다.

### Cited Findings
- FAQ(2022-10-18 게시): "Kakao Developers 서비스 약관 및 운영 정책을 준수할 경우, 상업적인 서비스에의 사용을 별도로 제한하지 않습니다." / "당사가 제공하는 API 를 재판매하거나 당사 제공 API 를 활용한 기능에 대해서 별도로 과금하는 등의 상업적 이용은 허용하지 않습니다." / "당사가 제공하는 API는 실시간으로 호출하여 사용하는 것만 가능합니다." — [DevTalk FAQ 125610](https://devtalk.kakao.com/t/faq-api/125610) (2026-12-14 열람)
- 같은 FAQ 페이지는 "카카오맵 좌측 하단 축척과 kakao 로고 관련 궁금증" 글을 관련 글로 걸어 두었지만 본문 답변은 이번에 확인하지 못했다 — [DevTalk FAQ 125610](https://devtalk.kakao.com/t/faq-api/125610)
- 화면 요소가 지도를 덮는 경우(바텀시트)에 대한 운영 측(C.L 스태프) 답변, 2026-10-08: "지도 노출 비율에 따른 기준이 있지는 않습니다." / "카카오맵 API의 지도가 베이스로 깔려있는 상태에서 CI 표기는 상시 노출되는 것을 기준으로 하고 있습니다만" — [DevTalk 152025](https://devtalk.kakao.com/t/copyright/152025)
- 2026-11-05 답변(검색 요약 경유): 지도 색 임의 변경은 권장하지 않으며 "카카오 로고와 저작권 표시는 변경하거나 가리지 않도록" 안내 — [DevTalk 152592](https://devtalk.kakao.com/t/js-api-css/152592) (원문 직접 열람은 못 함, 확인 필요)
- 운영정책: 저작권 고지 삭제·로고 변형 금지(제5조 13·17호, 제18조 ③) — [카카오 운영정책](https://developers.kakao.com/terms/ko/site-policies) (기존 약관 보고서에서 확인)
- 2026-10-29 공지: "SDK가 내부적으로 불러오는 스크립트, 지도 타일 이미지, 로드뷰 등 리소스의 주소를 직접 지정하여 호출하거나 해당 리소스를 별도로 저장하여 사용하는 방식은 허용하지 않습니다." daumcdn.net 은 "2026년 12월 1일 이후에는 별도 추가 안내 없이 종료될 수 있습니다." 로고·축척·오버레이·타 데이터 결합에 대한 언급은 없다 — [DevTalk 공지 152465](https://devtalk.kakao.com/t/api-daumcdn-net/152465)
- 개인 화면 캡처는 "개인 사용자의 화면 캡처와 같은 범위", 저장 이미지에도 로고·저작권 유지 — [DevTalk 152313](https://devtalk.kakao.com/t/topic/152313) (기존 보고서)

### Inferences
- **② 무료 DXF**: 사용자가 카카오 지도에서 고르는 것은 중심 좌표와 반경이라는 **사용자 입력값**이고, 내려가는 것은 브이월드 파일 원료로 만든 비카카오 데이터다. 카카오 API 응답(타일·로컬 API 결과)을 저장·가공하지 않으므로 "실시간 호출만"·"저장 금지"에 걸리지 않는다고 본다. → **문제 없음~해석상 위험(낮음)**.
  - 단, 지도 클릭 좌표를 카카오 **로컬 API(좌표→주소)** 로 바꿔 파일명·속성에 넣으면 "응답 결과 저장"이 된다. 파일에는 사용자가 입력한 좌표/반경만 쓴다.
- **② 유료화**: FAQ의 "API를 활용한 기능에 대해서 별도로 과금"은 범위가 넓다. 결제 흐름이 카카오 지도 화면에서 시작하면 "카카오 지도 기능에 돈을 받는다"로 읽힐 여지가 있다 → **해석상 위험(높음)**. 완화: (a) 유료 흐름은 지도 SDK와 분리된 입력(주소·도엽번호·좌표 직접 입력, 또는 브이월드 지도)에서만 연다, (b) 유료 전환 전에 DevTalk 공개 질문으로 답을 받아 `decisions/` 에 남긴다.
- **③ 오버레이**: 카카오 JS SDK의 CustomOverlay·지도 컨테이너 위 HTML 은 공식 기능이므로 얹는 것 자체는 문제 없다. 조건은 "CI 상시 노출". 축척 막대·방위·출처 줄을 좌측 하단(카카오 로고·축척·저작권 자리)에 두지 않는다. 카카오는 기본 축척이 로고 옆에 표시되므로 자체 축척 막대와 **둘이 다른 값을 보이면 혼란**(카카오 TM 축척 보정, constraints 2번)이다 → 자체 막대는 같은 계산식으로 검증하거나 SDK 기본 축척만 쓰는 쪽을 검토.
- **① 링크 패널**: 카카오 약관에서 지도 옆에 외부 링크를 두는 것을 막는 조항은 찾지 못했다 → 문제 없음.

### Gaps
- "지도 피커로 범위를 고르고 비카카오 데이터를 유료로 제공"에 대한 카카오 공식 답변: 찾지 못함(확인 필요). DevTalk 공개 질문 필요.
- FAQ 관련 글 "좌측 하단 축척과 kakao 로고" 본문: 미열람(확인 필요).
- 카카오 지도 위 자체 축척 막대를 금지/허용하는 조항: 찾지 못함.

---

## 2. 네이버 지도(NCP Maps): 같은 질문

### Takeaway
네이버 약관은 결과 데이터의 저장·가공(제7조 ⑨⑪)과 재판매(⑫)를 막지만, 지도를 범위 피커로 쓰고 다른 데이터를 주는 것이나 오버레이를 다루는 조항은 찾지 못했다. 2024-08 NCP 답변은 Static Map 합성 다운로드에 대한 것이라 ②③과 직접 같은 사안은 아니다. 다만 네이버는 실제로 모니터링·경고를 한 이력이 있어 "산출물" 해석이 가장 보수적인 곳이다.

### Cited Findings
- 결과 데이터 무단 "복제, 저장, 가공, 배포" 금지(제7조 ⑨, "회사의 사전 동의 없이"), "값을 리턴 받는 즉시 1회 자신의 서비스에서 사용하는 것만 허용"(제7조 ⑪), API/SDK 재판매 금지(제7조 ⑫), 회사가 "산출물 등 결과물 및 외부 송출 내역을 모니터링"(제7조 ⑬) — [NCP Maps 약관 v0.4 PDF](https://xv-ncloud.pstatic.net/images/provision/%5B%EB%AF%BC%EA%B0%84%5DMaps%EC%84%9C%EB%B9%84%EC%8A%A4%EC%9D%B4%EC%9A%A9%EC%95%BD%EA%B4%80_v0.4_(CLEAN)_1742433558704.pdf) (2025-03-20 시행, 최신판 여부 확인 필요; 기존 보고서 인용)
- NCP 2024-08 답변: Static Map 여러 장을 합쳐 jpg 로 내려받게 하는 것은 결과 데이터 저장으로 약관 위반 — `decisions/2026-12-13-naver-map-reprocessing.md` (저장소 내부 원문)
- Maps JS v3 문서: `logoControl` "NAVER 로고 컨트롤의 표시 여부입니다. (항상 노출로 변경)", `mapDataControl` "지도 데이터 저작권 컨트롤의 표시 여부입니다.", `scaleControl` "지도 축척 컨트롤의 표시 여부입니다." — [naver.maps MapOptions](https://navermaps.github.io/maps.js.ncp/docs/naver.maps.html#.MapOptions) (2026-12-14 열람)

### Inferences
- **② 무료 DXF**: 네이버 API의 결과 데이터(타일, 지오코딩 결과)를 파일에 넣지 않는다면 제7조 ⑨⑪의 "결과 데이터"가 아니다 → 해석상 위험(낮음). 지오코딩·역지오코딩 결과를 파일·로그에 넣으면 바로 ⑨⑪ 위반 소지.
- **② 유료화**: 네이버 약관에는 카카오 같은 "API 활용 기능 과금 금지" 문구를 찾지 못했다(⑫는 재판매). 그래도 2024 경고 이력 때문에 **네이버 화면에서 결제로 이어지는 흐름은 만들지 않는다**(카카오와 같은 완화책).
- **③ 오버레이**: 로고는 SDK가 "항상 노출"로 강제한다. 저작권 컨트롤(mapDataControl)은 끌 수 있지만 약관상 표시 의무(제7조 ⑩ 표시 게재 요청)와 맞추려면 **켜 둔다**. 자체 HTML이 둘을 덮지 않게 배치 → 문제 없음.
- 네이버 템플릿에는 SDK 기본 `scaleControl: true` 를 쓰는 것이 자체 막대보다 해석 부담이 적다(네이버가 제공하는 축척이므로 정확도 책임도 네이버 쪽).

### Gaps
- NCP의 오버레이·범위 피커 관련 공식 FAQ/답변: 찾지 못함(확인 필요). 1:1 문의로 제7조 ⑨ 사전 동의와 함께 묻는 것이 경로.
- Maps 약관 v0.4 이후 개정판 유무: 확인 필요.

---

## 3. Google Maps Platform: §3.2.3 제한과 피커·오버레이

### Takeaway
2026-08-26 수정 ToS의 §3.2.3(e)는 "Google 지도를 non-Google 지도·**non-Google Maps Content**와 연결하는 것"까지 금지 예시로 든다. 구글 지도에서 고른 범위로 비구글 지적·건물 데이터를 주는 ②, 그리고 구글 지도 옆에서 브이월드·S-Map 등으로 가는 ①은 이 문구에 걸칠 수 있다(해석상 위험). 오버레이(③)는 구글이 SDK로 제공하는 기능이고 금지 조항이 없으나, 표기를 가리면 §3.2.2(b) 위반이다. **결론: 구글 템플릿에는 ①②를 붙이지 않는다.**

### Cited Findings
- 최종 수정일 "Last modified August 26, 2026" (이전 2026-06-23, 2025-07-14 등) — [GMP ToS](https://cloud.google.com/maps-platform/terms) (2026-12-14 열람, HTML 원문 추출)
- §3.2.2(b): "Customer will display all attribution that (i) Google provides through the Services (including branding, logos, and copyright and trademark notices)… Customer will not modify, obscure, or delete such attribution." — 같은 출처
- §3.2.2(a): 고객 앱 이용약관에 Google Maps 포함 사실과 Google Maps 추가 약관·개인정보처리방침 적용을 고지해야 함 — 같은 출처
- §3.2.3(a) No Scraping: "Customer will not export, extract, or otherwise scrape Google Maps Content for use outside the Services." — 같은 출처
- §3.2.3(c) No Creating Content From Google Maps Content: "Customer will not create content based on Google Maps Content. For example… (i) trace or digitize roadways, building outlines… from the Maps JavaScript API Satellite base map type… (iv) use latitude/longitude values from the Places API as an input for point-in-polygon analysis" — 같은 출처
- §3.2.3(e) No Use With Non-Google Maps: "Customer will not use the Google Maps Core Services with or near a non-Google Map in a Customer Application. For example, Customer will not (i) display or use Places content on a non-Google Map, (ii) display Street View imagery and non-Google Maps on the same screen, or (iii) link a Google Map to non-Google Maps Content or a non-Google Map." — 같은 출처
- 정의: "Google Maps Content" means any content provided through the Services (whether created by Google or its third-party licensors), including map and terrain data, imagery, traffic data, and places data" — 같은 출처
- §3.2.3(d)(iii): Core Services를 "listings or directory service"나 광고 상품 생성·증강에 쓰지 않음 — 같은 출처

### Inferences
- **② (구글 화면에서 범위 선택 → 비구글 지적·건물 DXF)**: 사용자가 클릭한 좌표 자체는 "Google Maps Content"(Google이 제공한 콘텐츠)가 아니라고 볼 수 있어 (a)(c)는 직접 걸리지 않는다(단 Places/지오코딩 결과 좌표를 쓰면 (c)(iv)·(a)에 걸림). 그러나 (e)(iii) "link a Google Map to non-Google Maps Content"는 구글 지도 위 선택 → 비구글 지도 데이터(지적도는 그 자체가 지도 데이터) 제공이라는 구조와 문언상 겹친다. 또 결과 DXF를 구글 위성 캡처에 겹쳐 쓰라는 안내는 (e)의 "with or near a non-Google Map"과 (c)(i) 트레이싱 홍보로 번진다 → **해석상 위험(높음)**. 완화: 구글 템플릿·구글 선택 상태에서는 DXF 버튼을 숨긴다. DXF는 카카오/네이버/브이월드 선택 상태 또는 좌표 직접 입력에서만.
- **① 링크 패널**: 구글 지도와 같은 화면에서 브이월드·S-Map(비구글 지도) 링크를 범위에 맞춰 띄우는 것은 (e)(iii)의 "link a Google Map to… a non-Google Map"과 겹친다. 일반 링크(범위와 무관한 고정 링크)라면 위험이 낮다 → **해석상 위험**. 완화: 구글 선택 시 패널을 숨기거나, 패널이 구글 지도 상태(중심·확대)를 읽지 않고 사용자 입력 좌표만 쓰게 한다.
- **③ 축척 막대·방위·출처 줄**: Maps JS API는 OverlayView·커스텀 컨트롤을 공식 제공하므로 HTML 요소를 얹는 것 자체를 막는 조항은 찾지 못했다. 축척 막대는 "non-Google Map"이 아니다. 다만 (1) Google 로고·저작권 줄을 덮으면 §3.2.2(b) 위반(명확한 금지), (2) 웹 메르카토르 축척 계산이 틀리면 품질 문제 → 구글 템플릿은 SDK `scaleControl: true` 를 켜고 자체 막대는 넣지 않는 쪽이 가장 안전. 출처 줄에 "지도: Google" 같은 문구를 더하는 것은 표기를 늘리는 것이라 문제 없음.
- 서비스 이용약관에 Google Maps 포함·추가 약관 고지(§3.2.2(a))가 들어 있는지는 별개 점검 항목(기존 보고서 6단계).

### Gaps
- §3.2.3(e)(iii)의 "link"가 하이퍼링크·데이터 연동 중 무엇을 뜻하는지 Google의 해설·FAQ: 찾지 못함(확인 필요).
- Maps Service Specific Terms 2026 판의 오버레이·커스텀 컨트롤 관련 문구: 이번에 다시 열지 못함(확인 필요).

---

## 4. 브이월드 2D/3D API: 지도를 피커로 쓰는 것

### Takeaway
브이월드 약관은 영리 행위를 사전 승낙 없이 허용하고 캡처화면 출처 표기를 전제한다. 지도를 피커로만 쓰는 것을 막는 조항은 찾지 못했다 → 문제 없음. 제한은 API 결과 데이터의 저장·복제·제공(제19조 ④⑥)이므로, ②의 원료는 API·WFS가 아니라 **파일 다운로드 경로**여야 한다(별도 노트 `cadastral_notice_licensing.md` 와 같은 결론).

### Cited Findings
- "운영기관의 사전 승낙 없이 서비스를 이용하여 영리 행위를 할 수 있"음(제20조 ③), 결과물·"오픈플랫폼 지도서비스 등 캡처화면"에 출처 표기(제13조 ⑨), "데이터는 무단으로 저장하지 못합니다"(제19조 ⑥), 사전 승낙 없는 복사·복제·변경·타인 제공 금지(제19조 ④), 3D 공개제한 공간정보 무단 복제 금지(제14조 ④5호) — [브이월드 이용약관](https://www.vworld.kr/v4po_prcint_a001.do) (2026-10-30 시행, 기존 보고서·시장조사 보고서 인용)

### Inferences
- ②를 유료화한다면 **브이월드 지도를 피커로 쓰는 유료 흐름**이 민간 3사보다 약관상 깔끔하다(영리 허용). 단 데이터 라이선스(CC BY vs 제19조 충돌)는 서면 질의 전까지 확인 필요.
- ③ 출처 줄은 제13조 ⑨의 "운영기관이 별도로 정하는 방법" 문구를 그대로 넣어야 한다(문구 확인 필요).

### Gaps
- 제13조 ⑨의 출처 표기 문구 원문, 2D 지도 API 키 호출 한도: 확인 필요.

---

## 5. Google AdSense · Google 검색 · 네이버 검색: 다운로드 페이지 광고, 대량·AI 생성 페이지

### Takeaway
④ 규제 설명 수천 페이지가 가장 위험하다. AdSense 정책이 "자동 생성 콘텐츠에 수동 검토·큐레이션 없이 광고를 넣지 말라"고 직접 쓰고, Google 스팸 정책의 "scaled content abuse"(생성형 AI로 가치 없이 많은 페이지)와 "doorway abuse"(지역·도시별로 비슷한 페이지)가 이 형태를 예로 든다. ② 다운로드 화면은 "콘텐츠 없는 화면"·"다운로드 링크로 오인될 배치" 금지에 걸칠 수 있다.

### Cited Findings
- AdSense 프로그램 정책(Last updated: August 4, 2026): Google 광고를 "Placed on any non-content-based page", "Placed on pages published specifically for the purpose of showing ads"에 두지 않음. 광고를 "in a way that might be mistaken for menu, navigation or download links" 배치 금지, 위반 예 "False claims of streaming content, or downloads" — [AdSense 프로그램 정책](https://support.google.com/adsense/answer/48182?hl=en)
- 게시자 정책 "Google-served ads on screens without publisher-content": "We do not allow Google-served ads on screens: without publisher-content or with low-value content, that are under construction, that are used for alerts, navigation or other behavioral purposes" / "Ads should not be placed on "dead end" or no content screens (e.g., Thank You, Exit, Error pages, etc.)" / **"Don't place ads on automatically generated content without manual review or curation."** (페이지에 수정일 표시 없음) — [Publisher Policies 11112688](https://support.google.com/publisherpolicies/answer/11112688?hl=en)
- 별도 정책 "Google-served ads on screens with replicated content"가 있음(본문 미열람) — [Publisher Policies 11190248](https://support.google.com/publisherpolicies/answer/11190248?hl=en)
- Google 검색 스팸 정책 — Scaled content abuse: "many pages are generated for the primary purpose of manipulating search rankings and not helping users… no matter how it's created", 예 "Using generative AI tools or other similar tools to generate many pages without adding value for users", "Scraping feeds… to generate many pages", "Stitching or combining content from different web pages without adding value" — [Google 스팸 정책](https://developers.google.com/search/docs/essentials/spam-policies) (수정일 표시 없음; 2024-03 도입 시기는 이번에 원문 확인 못함)
- 같은 문서 — Doorway abuse 예: "Having multiple domain names or pages targeted at specific regions or cities that funnel users to one page", "Creating substantially similar pages that are closer to search results than a clearly defined, browseable hierarchy" — 같은 출처
- 같은 문서 — Site reputation policy: 제3자 콘텐츠를 호스트 사이트의 순위 신호를 빌리려 게시하는 경우. 맵샷 ④는 자체 콘텐츠라 직접 해당 없음 — 같은 출처
- Google 생성형 AI 콘텐츠 안내: 생성형 AI로 "to generate many pages without adding value for users may violate" scaled content abuse. "It is critical to manually factcheck and review all AI-generated content for accuracy and trustworthiness before publishing." 검토는 title·meta description·구조화 데이터·alt 에도 적용 — [Using generative AI content](https://developers.google.com/search/docs/fundamentals/using-gen-ai-content)
- 네이버: 원본 문서를 가리는 'SONAR' 알고리즘 도입, 웹문서 가이드라인 12개 공개(보도자료) — [네이버 보도자료 28929](https://navercorp.com/media/pressReleasesDetail?seq=28929). "기계 생성으로 의심되는 문서"는 노출 제한된다는 안내는 2차 인용(i-boss)이라 원문 확인 필요 — [i-boss](https://www.i-boss.co.kr/ab-6141-66480)

### Inferences
- **④ 규제 설명 페이지**: 지자체 약 240 × 용도지역 21종을 한 틀로 찍으면 doorway("pages targeted at specific regions or cities", "substantially similar pages")와 scaled content abuse 예시 문언에 그대로 들어간다. LLM 문장을 검토 없이 싣고 광고를 붙이면 AdSense "automatically generated content without manual review" 금지에 **문언상 직접 해당** → 검토 절차가 없으면 사실상 **명확한 금지**, 있으면 **해석상 위험(높음)**. 완화:
  1. 숫자(건폐율·용적률 등)는 조례 표에서 규칙으로 뽑고 조례 원문 링크·기준일을 단다(LLM은 설명 문장에만).
  2. 조례 값이 국토계획법 시행령 기본값과 같은 페이지는 만들지 않거나 상위 페이지로 묶고 `noindex`. 실제로 차이가 있는 조합만 색인.
  3. 시범(특·광역시)은 사람이 한 장씩 검토한 페이지에만 광고를 켠다. 미검토 페이지는 광고 없이 `noindex`.
  4. 페이지 계층(시도 → 시군구 → 용도지역)을 탐색 가능한 구조로 두고 검색결과 같은 목록 페이지를 대량 생성하지 않는다(doorway 예시 회피).
  5. 사이트 전체 평가로 번지면 기존 뉴스 페이지 유입까지 잃는다(추론, Google은 스팸 정책 위반 시 사이트 단위 조치 가능성을 언급 — 원문 확인 필요). 시범 후 Search Console 수동 조치·색인 비율을 보고 확장.
- **② 다운로드 화면**: 페이지 본문이 "범위 확인 + 다운로드 버튼"뿐이면 "non-content-based page"·"behavioral purposes" 화면에 가깝다 → 광고 **해석상 위험**. 다운로드 버튼과 광고를 붙여 두면 "mistaken for… download links" 위반 소지 → **명확한 금지 쪽**. 완화: 다운로드 완료·진행 화면에는 광고를 두지 않는다. 광고는 데이터 설명·레이어 안내·출처·사용법 본문이 있는 영역에만, 버튼과 시각적으로 떨어뜨린다(기존 규칙 "클릭 유도 버튼 옆 배치 금지"와 같은 선).
- **① 링크 패널**: 링크 목록 자체는 문제 없지만 패널 속 링크 바로 옆 광고는 "navigation" 오인 배치에 해당할 수 있다 → 패널 안에는 광고를 두지 않는다.
- 네이버: 공식 저품질 기준 문서를 찾지 못했다. SONAR(원본 판별)가 있으므로 조례·법령 문장을 그대로 옮긴 페이지는 원문(법제처·자치법규정보시스템)보다 낮게 평가될 가능성이 크다(추론).

### Gaps
- Google scaled content abuse 정책 도입일(2024-03 발표)과 사이트 단위 조치 문구: 이번에 원문을 열지 못함(확인 필요).
- AdSense "replicated content" 정책 본문: 미열람(확인 필요).
- 네이버 서치어드바이저의 자동 생성·유사문서 공식 기준 원문: 찾지 못함(확인 필요). 검색 결과 대부분이 블로그·대행사 글이었다.

---

## 6. Cloudflare Pages · Workers · R2: 큰 데이터 파일 서빙

### Takeaway
약관상 막는 것은 **CDN으로 "video or a disproportionate percentage of… other large files"를 유료 서비스 없이 서빙**하는 경우다. DXF 원료 조각을 Pages 정적 자산으로 대량 서빙하면 여기에 걸칠 수 있고, 더 현실적인 벽은 **Pages 무료 플랜 2만 파일 한도**와 **R2 무료 10GB**(연속지적도 전국 원본 약 12.4GB)다.

### Cited Findings
- Service-Specific Terms(Application Services) CDN 절, 최종 수정 2026-09-28: "Unless you are an Enterprise customer, Cloudflare offers specific Paid Services… that you must use in order to serve video and other large files via the CDN." 이를 쓰지 않고 "serve video or a disproportionate percentage of pictures, audio files, or other large files" 하면 조치 가능. 명시된 서비스는 Developer Platform, Images, Stream — [Cloudflare Service-Specific Terms](https://www.cloudflare.com/service-specific-terms-application-services/)
- 2023 약관 개편 때 이 제한이 Self-Serve Subscription Agreement 2.8절에서 CDN 전용 조항으로 옮겨졌고, R2 등 Cloudflare 서비스에 둔 대용량 파일은 허용 범위라고 설명 — [Cloudflare 블로그 "Goodbye, section 2.8"](https://blog.cloudflare.com/updated-tos/) (2023-05)
- Pages 한도(dateModified 2026-11-28): "The maximum file size for a single Cloudflare Pages site asset is 25 MiB." / "Cloudflare Pages sites can contain up to 20,000 files on the Free plan." Pages Functions 요청은 Workers 요청 쿼터에 합산 — [Pages limits](https://developers.cloudflare.com/pages/platform/limits/)
- R2 무료(2026-12-08 수정): 저장 "10 GB-month / month", Class A 100만/월, Class B 1,000만/월, egress 무료("Direct egress from R2… has no transfer charge"), Standard storage 에만 적용 — [R2 pricing](https://developers.cloudflare.com/r2/pricing/)
- Workers 무료 하루 10만 요청 — `architecture/constraints.md` 8번(이번에 원문 재확인 못 함, 확인 필요)
- 연속지적도 전국 12,390MB(브이월드 데이터 다운로드 dsId=23) — 시장조사 보고서 인용, [브이월드](https://www.vworld.kr/dtmk/dtmk_ntads_s002.do?svcCde=NA&dsId=23)

### Inferences
- **Pages 정적 자산으로 조각 서빙**: 시도 하나를 작은 격자로 자르면 수천~수만 파일이 쉽게 나온다. 2만 파일 한도는 기존 프론트 자산과 **합산**이므로 전국 확장은 Pages로 불가에 가깝다(추론). 또 사이트 트래픽 대부분이 데이터 조각이 되면 CDN 절의 "disproportionate percentage of… large files"에 걸칠 수 있다 → **해석상 위험**.
- **R2 + Worker(또는 r2.dev/커스텀 도메인)**: 2023 블로그 기준 R2는 허용 경로이고 egress 무료다. 다만 2026-09-28 문구는 R2를 이름으로 들지 않고 "Developer Platform"만 든다(R2가 Developer Platform에 속하는지 확인 필요). 저장은 10GB 무료 → 전국 원본을 그대로 두면 초과. 완화: 원본 SHP가 아니라 **필요 속성만 남기고 단순화·압축한 조각**(예: FlatGeobuf/PMTiles 등)으로 줄여 시범 1개 시도부터. 10GB 초과·Class B 1,000만 초과는 **인프라 비용 추가 = 운영자 사전 승인 대상**.
- 브라우저가 조각을 받을 때 요청 경로(조각 ID)는 대략적 위치를 드러낸다. Worker 로그·Analytics에 조각 ID를 남기지 않는 설정이 constraints 7번(위치정보)과 맞다(추론).
- Workers 경유 서빙은 요청 1건 = Workers 쿼터 1건 → 하루 10만 한도와 sitemap·뉴스 meta 함수가 같은 쿼터를 나눠 쓴다. r2.dev/커스텀 도메인 직접 공개 버킷이면 Workers 쿼터를 쓰지 않는다(확인 필요).

### Gaps
- R2가 2026-09-28 CDN 절의 "Developer Platform"에 포함되는지 문구 확인: 확인 필요.
- Self-Serve Subscription Agreement 현행 본문의 비HTML 콘텐츠 조항 유무: 이번에 원문을 열지 못함(확인 필요). 2023 블로그 기준으로는 CDN 전용 조항으로 이동.
- Workers 무료 일 10만 요청의 2026-12 현행 수치: 확인 필요.
