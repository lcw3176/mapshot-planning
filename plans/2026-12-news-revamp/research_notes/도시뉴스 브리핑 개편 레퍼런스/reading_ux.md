# 뉴스·브리핑 페이지의 가독성과 UX (한국어 본문 포함) — 도시뉴스 브리핑 개편용

조사일: 2026-12-13. 웹 검색과 원문 확인으로 조사했다. 인용은 15단어 미만이다. 출처 없는 내용은 '추론' 또는 '빈칸'에 둔다.

## 1. 훑어 읽기 연구: 사람은 브리핑을 어떻게 읽나 (NN/g, Reuters, Axios)

### 요점
사람들은 웹 글을 처음부터 끝까지 읽지 않고, 주로 제목과 소제목만 훑는다(layer-cake 패턴). 그래서 각 절의 제목 자체가 그 절의 핵심 내용을 담아야 하고, 가장 중요한 단어를 제목 앞에 둬야 한다. 지금 브리핑처럼 인사말로 시작하는 구성은 이 원칙과 정반대다.

### 출처 있는 사실
- 소제목과 본문을 오가며 훑는 layer-cake 패턴을 NN/g 는 "단연 가장 효과적인 훑어 읽기 방식"이라고 부른다. 2004년 연구에서 처음 기록했다. 소제목이 없는 페이지는 덜 효율적인 F 패턴으로 읽힌다. (2019-08-04, Kara Pernice) — [NN/g Layer-cake](https://www.nngroup.com/articles/layer-cake-pattern-scanning/)
- 제목 작성 원칙(NN/g):
  - 절 안의 주제를 전부, 그리고 그 주제만 담는다.
  - 간결하게 쓴다.
  - 정보를 담은 단어를 앞에 둔다.
  - 시각적으로 일관되게 눈에 띄게 하되, 광고처럼 보일 만큼 지나치게 키우지 않는다.

  NN/g 는 글자 수 기준은 제시하지 않는다. — [NN/g Layer-cake](https://www.nngroup.com/articles/layer-cake-pattern-scanning/)
- NN/g 가 정리한 훑어 읽기 패턴은 F, spotted, layer cake, commitment 네 가지다. — [NN/g text scanning patterns](https://nngroup.com/articles/text-scanning-patterns-eyetracking/)
- 모바일 이해도:
  - 2011년 cloze 테스트에서 아이폰 크기 화면 점수는 데스크톱의 절반 수준이었다(39.18% 대 18.93%).
  - 2016년 후속 연구에서는 일반 글에 실질적인 차이가 없었다. 다만 글이 어려울수록 모바일에서 읽기가 더 힘들어졌고, 단어당 읽는 시간도 약 30ms 더 걸렸다.

  — [NN/g mobile content](https://www.nngroup.com/articles/mobile-content/), [NN/g 2011](https://nngroup.com/articles/mobile-content-is-twice-as-difficult-2011)
- NN/g 는 모바일 첫 화면에 꼭 필요한 정보만 두고, 부차적인 내용은 다음 단계로 미루라고 권한다. — [NN/g defer secondary content](https://www.nngroup.com/articles/defer-secondary-content-for-mobile/)
- Axios Smart Brevity:
  - "What's new"와 "Why it matters"를 항상 먼저 쓴다. 볼드 라벨과 짧은 블록으로 훑어 읽게 만든다.
  - "Why it matters"는 한두 문장으로 쓴다.
  - 기사에 단어 수를 표시해 독자의 시간을 존중한다는 신호로 삼았다.

  — [Axios HQ](https://help.axioshq.com/smart-brevity), [Smart Brevity guidance](https://www.axioshq.com/features/smart-brevity-guidance), [Fast Company](https://www.fastcompany.com/90355858/axios-is-now-begging-you-to-finish-reading-its-newsletters). 형식 효과에 대한 독립적인 검증은 찾지 못했고, 위 주장은 회사 자체의 주장이다.
- Reuters DNR 2025 (시장 전체):
  - 선호하는 뉴스 형식은 텍스트 55%, 영상 31%, 오디오 15%다.
  - 18–24세는 영상·오디오를 선호하는 비율이 훨씬 높다.
  - 젊은 층은 뉴스를 "더 이해하기 쉽고, 덜 우울한" 형태로 원한다.

  — [DNR 2025 Executive summary](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2025/dnr-executive-summary), [Oxford 보도자료](https://www.politics.ox.ac.uk/news/young-audiences-are-redefining-how-they-consume-news-new-reuters-report-argues)

### 추론
- 상세 페이지 맨 위의 인사말은 화면에서 가장 비싼 첫 줄을 쓸모없는 내용에 쓰는 셈이다. 인사말을 없애고 "오늘 핵심 3줄"로 바꾸는 것이 가장 효과가 클 것으로 본다.
- 카테고리 소제목(예: "교통")에는 내용이 없다. "교통: ○○선 연장 예타 통과"처럼 카테고리 라벨 뒤에 핵심 사실을 붙여야 layer-cake 패턴에 맞는다.
- 각 절 첫 문장에 Axios 식 "왜 중요한가"를 한 줄 넣으면 훑는 사람에게 가치가 전달된다.

### 빈칸
- 한국어 독자를 대상으로 한 시선 추적 연구(F 패턴, layer-cake)는 찾지 못했다.

## 2. 한국어 본문 타이포그래피 (줄 길이, 행간, 글자 크기, 문단, 국내 앱)

### 요점
한국어 줄 길이와 행간에 대한 공식 수치 기준은 없다. W3C klreq 도 줄 길이 수치는 제시하지 않는다. 실무에서 흔히 쓰는 값은 다음과 같다.
- 모바일 한 줄 30–40자
- 본문 16px(Android/Roboto) 또는 17pt(iOS)
- 고딕 계열 서체
- 어절 단위 줄바꿈

### 출처 있는 사실
- W3C klreq(한국어 조판 요구사항):
  - 2026-03-21 Group Note Draft. 승인된 표준이 아니다.
  - 줄 길이 기준은 없다.
  - 행간 예시로 글자 크기의 160%를 든다. 다만 행간(leading)은 아직 열린 이슈(#13)다.
  - 한글은 글자 단위 줄바꿈과 어절 단위 줄바꿈을 모두 허용한다.
  - 연속된 아라비아 숫자, 말줄임표, 줄표 안에서는 줄을 바꾸지 않는다.
  - 닫는 괄호·쉼표·마침표는 줄 첫머리에 오지 않는다.
  - 가로쓰기에서 줄이 짧으면 들여쓰기를 하지 않아도 된다.

  — [W3C klreq](https://www.w3.org/TR/klreq/)
- 모바일 한 줄 30–40자를 권하는 국내 블로그가 있다. Baymard 의 줄 길이 조언을 근거로 든다. 다만 한국어로 따로 검증된 수치는 아니다. — [velog 타이포그라피 10](https://velog.io/@hyounglee/typography-for-web-10), [i-boss](https://www.i-boss.co.kr/ab-6141-50294)
- 플랫폼 권장 본문 크기는 iOS 17pt(SF, 산돌고딕네오 기준), Android 16px(Roboto 기준)이다(국내 2차 자료). — [inthiswork 모바일 UI 텍스트 가독성](https://inthiswork.com/archives/250750)
- 서체 연구:
  - 한 학위논문은 명조체를 모바일에서 가장 가독성 높은 서체로 볼 수 없다고 결론 냈다.
  - 2016년 고령자 연구에서는 고딕이 명조보다 가독성이 높았다. 같은 연구에서 자간·행간 넓이는 가독성에 유의한 영향이 없었다.

  — [한성대 논문](https://dspace.hansung.ac.kr/bitstream/2024.oak/7029/2/200000004507.pdf), [koreascience 2016](https://koreascience.kr/article/JAKO201606776007417.pdf)
- 네이버 뉴스 '요약봇':
  - 2017년 11월부터 본문의 주요 문장 3개를 추출해 보여줬다.
  - 이후 AI 모델이 자연스러운 문장으로 다시 쓰는 방식으로 바뀌었다.
  - 네이버는 요약 과정에서 원문을 저장하거나 학습에 쓰지 않는다고 설명한다.

  — [아이뉴스24](https://www.inews24.com/view/1908856)

### 추론
- 권장 CSS 값(제안이며 출처 있는 표준이 아니다):
  - `word-break: keep-all`(어절 단위 줄바꿈). klreq 가 허용하는 방식이고, 국내 웹에서 흔한 관행이다.
  - `max-width` 는 약 34–36em. 한글 한 글자가 대략 1em 이므로 한 줄 30–40자가 된다.
  - 본문 `font-size: 16–17px`, `line-height: 1.6–1.7`(klreq 예시 160%와 맞음).
  - 문단 들여쓰기는 하지 않는다.
- 문단은 2–3문장, 모바일 화면 기준 4–5줄 이하가 적당해 보인다. 근거는 NN/g 의 짧은 블록 권고와 Axios 관행이다. 한국어로 따로 측정한 연구는 없다.
- Vuetify 기본 본문(`text-body-1`)은 Roboto 를 기준으로 한다. 한글 폴백 서체(Pretendard, 시스템 고딕 등)와 행간을 따로 지정해야 하는지 확인이 필요하다.

### 빈칸
- 토스피드와 뉴닉 웹의 구체적인 레이아웃 수치(글자 크기, 줄 길이, 카드 구성)는 공개된 1차 자료를 찾지 못했다. 직접 화면을 캡처해 비교해야 한다.
- 한국어 최적 줄 길이에 대한 실험 연구는 찾지 못했다.

## 3. 목록(인덱스) 페이지 패턴

### 요점
목록 제목이 모두 "도시뉴스 브리핑 (날짜)"로 똑같으면 목록에서 아무 정보도 얻을 수 없다. NN/g 의 '정보 담은 단어를 앞에' 원칙과 Google Discover 의 '내용을 담은 제목' 정책 모두 제목에 그날의 뉴스를 담으라고 요구한다.

### 출처 있는 사실
- Google Discover:
  - 제목은 실제 내용을 담아야 한다.
  - 정보를 감추는 제목, 과장된 제목, 자극적인 제목은 금지된다.
  - 이미지는 가로 1200px 이상, 30만 화소 이상, 16:9 비율이어야 한다.
  - `max-image-preview:large` 를 설정해야 한다.
  - 로고처럼 일반적인 이미지나 글자가 많은 이미지는 피한다.
  - 특별한 마크업은 필요 없다.

  (페이지에 날짜 표기 없음) — [Google Discover](https://developers.google.com/search/docs/appearance/google-discover)
- 제목에서 정보를 담은 단어를 앞에 둔다. — [NN/g Layer-cake](https://www.nngroup.com/articles/layer-cake-pattern-scanning/)
- Axios 는 단어 수(읽는 시간) 표시를 독자의 시간을 존중하는 신호로 쓴다. — [Fast Company](https://www.fastcompany.com/90355858/axios-is-now-begging-you-to-finish-reading-its-newsletters)
- 뉴스레터 재설계 사례에서는 "30초 안에 읽을지 말지를 결정하게 해주는가"를 첫 기준으로 삼았다(국내 사례, 1개). — [틸노트](https://tilnote.io/pages/6a34812d478fbed2735882c4)

### 추론
- 목록 항목 구성 제안:
  - 제목: 그날 가장 큰 뉴스 1건. 예: "○○ 재개발 인가 외 4건"
  - 날짜: 작은 메타 정보로 내린다.
  - 미리보기: 인사말 대신 핵심 3줄을 불릿으로 보여준다.
  - 메타: 카테고리·지역 칩, "약 n분"
- 날짜 탐색: 오늘/어제/이번 주와 달력 선택. 지역별·카테고리별 아카이브는 지도 레이어와 연결한다.
- "지난 방문 이후 새 브리핑"은 localStorage 만으로 구현할 수 있어 서버 비용이 들지 않는다. 다만 효과에 대한 근거는 찾지 못했다.

### 빈칸
- "since your last visit" 같은 표시가 재방문에 주는 효과에 대한 연구는 찾지 못했다.
- Article 구조화 데이터 문서는 이번에 원문을 확인하지 못했다(확인 필요).

## 4. 상세 페이지에 넣을 모듈

### 요점
맨 위에 요약 박스(3줄)를 두는 것이 가장 근거가 많다. 2025년 Reuters 조사에서 독자가 가장 원한 AI 기능이 기사 요약(27%)이었고, 네이버도 같은 형식을 2017년부터 운영해 왔다. 주장 옆에 출처를 다는 것은 AI 글의 신뢰 손실을 줄이는 근거 있는 방법이다(5절 참고).

### 출처 있는 사실
- DNR 2025 AI 기능 관심도:
  - 기사 요약 27%, 번역 24%, 추천 21%, 뉴스 챗봇 18%.
  - 응답자의 66%가 하나 이상의 기능에 관심을 보였다.
  - 무엇을 고를지 개인화하는 것보다 형식을 바꾸는 쪽에 관심이 더 컸다.
  - 젊은 층일수록 관심이 높았다.

  — [DNR 2025 Executive summary](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2025/dnr-executive-summary)
- 네이버 요약봇은 3문장 요약 형식을 2017년부터 운영했다. — [아이뉴스24](https://www.inews24.com/view/1908856)
- klreq: 번호·불릿 목록은 둘째 줄부터 들여쓴다(내어쓰기). — [W3C klreq](https://www.w3.org/TR/klreq/)
- NN/g 는 소제목과 불릿 목록을 잘 정리된 웹 글의 특징으로 본다. — [NN/g mobile content](https://www.nngroup.com/articles/mobile-content/)

### 추론
- 상세 페이지 순서 제안:
  1. 제목(그날 핵심 뉴스)
  2. "오늘 3줄" 요약 박스
  3. 번호를 매긴 항목 4–5개
  4. 정부 보도자료 블록
  5. 용어 풀이 (기본 접힘)
  6. 출처
- 각 항목 구성:
  - "카테고리 · 핵심 사실" 소제목
  - 무엇/어디/언제/얼마 사실표 (2열 표나 정의 목록)
  - 본문 2–3문장
  - "다음 일정"(단계 표시: 계획→인가→착공→준공 중 현재 위치)
  - 지역 칩
  - 그 항목의 출처 링크를 바로 옆에
- 맺음말(outro)은 인사말과 같은 이유로 없애거나 "내일 볼 일정" 한 줄로 바꾸는 편이 낫다.
- 같은 날 내용을 고치면 "업데이트 HH:MM" 라벨을 붙인다(관행이며 근거 연구는 찾지 못했다).
- 작은 지도: 이미 지도 레이어가 있으므로 항목별로 지역 미니맵이나 "지도에서 보기" 딥링크를 달면 이 서비스만의 차별점이 된다.

### 빈칸
- 사실표나 타임라인 모듈이 이해도나 체류 시간을 높인다는 정량 연구는 찾지 못했다.

## 5. 시각적 신뢰: AI 작성 표시와 이미지

### 요점
AI 작성이라고 표시하면 신뢰가 평균적으로 떨어진다. 하지만 사용한 출처 목록을 공개하면 그 손실이 대부분 상쇄된다(Toff & Simon). 그러니 AI 표시는 숨기지 말고 "AI 요약 · 출처 n건 기반 · 사람이 검토"처럼 출처와 사람의 개입을 함께 보여주는 형태가 근거에 맞는다.

### 출처 있는 사실
- Toff & Simon 실험:
  - AI 생성 라벨이 붙은 뉴스는 정확성이나 공정성 평가가 같아도 덜 신뢰받았다.
  - 이 손실은 원래 뉴스를 많이 신뢰하던 사람에게 집중됐다.
  - 사용한 출처 목록을 공개하면 신뢰 손실이 대체로 상쇄됐다.
  - 응답자의 80% 이상이 AI 사용 사실을 알려야 한다고 답했다.
  - 공개를 원하는 사람의 78%가 AI 사용 방식을 설명하는 메모를 원했다.

  (2023, 일부 버전은 프리프린트) — [Nieman Lab 2023-12](https://www.niemanlab.org/2023/12/most-readers-want-publishers-to-label-ai-generated-articles-but-trust-outlets-less-when-they-do/), [ORA](https://ora.ox.ac.uk/objects/uuid:65830edf-2b12-41f6-98e3-5855de38dfdd)
- 헤드라인에 AI 라벨을 붙이면 참·거짓과 관계없이 정확성 인식과 공유 의향이 떨어졌다. 효과 크기는 '거짓' 라벨의 약 1/3이었다. — [PNAS Nexus](https://academic.oup.com/pnasnexus/article/3/10/pgae403/7795946)
- AI 사용을 얼마나 자세히 공개하는지가 신뢰에 미치는 영향을 다룬 2026년 arXiv 논문이 있다(내용 미확인, 확인 필요). — [arXiv 2601.09620](https://arxiv.org/pdf/2601.09620)
- DNR 2025:
  - 사람이 개입하는 방식을 더 편하게 받아들인다.
  - 순기대치: 이해하기 쉬워짐 +7, 투명성 −8, 정확성 −8, 신뢰성 −18.
  - 영국에서 AI 뉴스가 편하다는 응답은 11%, 인도는 44%다.

  — [DNR 2025](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2025/dnr-executive-summary)
- Generative AI and News 2025: 완전히 AI로 만든 뉴스가 편하다는 응답은 12%, 사람이 개입하면 21%다(2차 요약 인용). — [Generative AI and News 2025](https://users.ox.ac.uk/~polf0572/publication/generative-ai-and-news-report-2025/)
- DNR 2026:
  - AI 답변을 신뢰한다는 응답은 20%로, 뉴스 전반(37%)보다 낮다. 37%는 2015년 이후 최저치다.
  - 뉴스용 챗봇을 매주 쓰는 비율은 10%(2025년 7%)이고, 18–24세는 17%다.

  (2차 보도 기준) — [Nieman Lab 2026-11](https://www.niemanlab.org/2026/11/ai-is-becoming-an-information-gateway-audiences-still-dont-want-it-making-their-news/), [DNR 2026 executive summary](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2026/dnr-executive-summary)
- Discover 이미지 정책: 대표성 있는 이미지를 써야 하고, 로고나 글자 많은 이미지는 피한다. — [Google Discover](https://developers.google.com/search/docs/appearance/google-discover)

### 추론
- 라벨 위치: 제목 바로 아래 메타 줄에 "AI가 공공기관·언론 발표 n건을 요약 · 운영자 검토 여부"를 넣고, 각 항목 옆에 출처를 단다. 맨 아래로 접어 둔 출처 목록만으로는 Toff & Simon 의 '출처 공개' 효과가 약할 수 있다(확인 필요). 출처는 항목 옆에 보이게 두는 편이 낫다.
- 핫링크한 언론사 사진:
  - 저작권·핫링크 위험이 있다. 이 부분은 다른 조사(constraints)에서 확인 필요.
  - 대표성이 약하다.
  - Discover 기준(1200px, 16:9)도 보장되지 않는다.

  자체 생성한 지역 지도 이미지(해당 지역 핀)가 저작권, 대표성, 서비스 정체성 세 면에서 모두 더 낫다고 본다.

### 빈칸
- 한국 독자의 AI 뉴스 수용도(한국 DNR 수치)는 이번에 확인하지 못했다. 한국언론진흥재단 DNR 한국 보고서에서 확인 필요.
- 생성 지도와 언론 사진 중 무엇이 신뢰나 클릭률에 유리한지 비교한 연구는 찾지 못했다.

## 6. 읽기를 해치지 않는 광고 배치

### 요점
Better Ads 기준은 모바일 본문 광고 밀도 30% 이하다. Auto Ads 는 특정 영역 제외와 페이지 제외를 지원한다. 요약 박스와 사실표 사이에 광고가 끼지 않도록 제외 영역을 지정하는 것이 핵심이다.

### 출처 있는 사실
- Better Ads 모바일 광고 밀도: 본문 세로 높이의 30%를 넘으면 위반이다.
  - 본문 안 모든 광고 높이를 더해 본문 높이로 나눠 계산한다.
  - 헤더, 푸터, 관련 기사, 본문 아래 광고는 계산에서 뺀다.
  - 고정(sticky) 광고는 한 번만 센다.

  (2018-02-16 개정) — [Better Ads Standards](https://www.betterads.org/mobile-ad-density-higher-than-30/)
- AdSense Auto Ads:
  - 제외 영역은 CSS 선택자로 지정하며 인페이지 광고에만 적용된다. 앵커 같은 오버레이 광고는 막지 못한다.
  - 선택자가 바뀌면 제외가 풀린다.
  - 페이지 제외는 # 프래그먼트나 쿼리 파라미터가 있는 URL을 지원하지 않는다.
  - 적용까지 최대 1시간 걸린다.
  - 광고 로드 슬라이더는 2026-04-16 부터 배너용 '고급 설정'(광고 수, 광고 간 거리)으로 대체된다고 공지됐다. 현재 계정 화면은 확인 필요.

  — [AdSense 제외 영역](https://support.google.com/adsense/answer/12626543), [AdSense 페이지 제외](https://support.google.com/adsense/answer/9305577), [AdSense 설정 변경 공지](https://support.google.com/adsense/answer/16531757)

### 추론
- 요약 박스, 사실표, 출처 블록은 안정적인 id/class 로 감싸 제외 영역으로 지정한다. 광고는 항목 사이(2번째 항목 뒤)와 본문 끝에만 들어가게 한다.
- SPA 라우팅이라 URL이 프래그먼트(#) 방식이면 페이지 제외가 작동하지 않는다. Vue Router 가 history 모드인지 확인이 필요하다.
- 선택자가 바뀌면 제외가 풀리므로, 클래스 이름에 "광고 제외용이니 바꾸지 말 것"이라는 주석을 남긴다(저장소 관례).

### 빈칸
- 광고 위치가 읽기 완료율에 주는 영향을 다룬 독립 연구는 찾지 못했다.

## 7. 재방문 기능 (이메일, RSS, 푸시, 지역 팔로우, 북마크)

### 요점
재방문 기능의 효과를 비교한 1차 자료는 이번에 찾지 못했다. 비용 없이 만들 수 있는 것은 RSS, localStorage 기반 지역 팔로우와 북마크, "새 브리핑" 표시다. 이메일과 푸시는 발송 인프라 비용이나 운영 부담이 생겨 사전 승인이 필요하다.

### 출처 있는 사실
- DNR 2025: 무엇을 고를지 개인화하는 것보다 형식을 개인화하는 쪽에 관심이 더 컸다. 지역 팔로우 같은 선택 개인화는 기대 효과를 너무 높게 잡지 말아야 한다는 신호다. — [DNR 2025](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2025/dnr-executive-summary)

### 추론
- 우선순위 제안:
  1. 지역 팔로우(localStorage, 목록에서 내 지역 항목을 위로 올림)
  2. RSS 피드(정적 생성, 무료)
  3. 이메일(무료 티어 안에서 가능한지 조사 후 승인)

  웹 푸시는 iOS PWA 제약과 구독 동의 UX 부담이 있어 뒤로 미룬다(확인 필요).

### 빈칸
- 뉴스 서비스의 이메일·푸시·RSS 재방문 효과에 대한 신뢰할 만한 수치는 찾지 못했다(DNR 원문의 이메일 뉴스 이용률 표를 확인해야 함).
- 토스피드, 뉴닉의 팔로우·북마크 UX 사례는 1차 자료를 찾지 못했다.
