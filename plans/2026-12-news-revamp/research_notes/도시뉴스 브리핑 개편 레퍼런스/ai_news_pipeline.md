# AI 뉴스 브리핑·요약: 실패 사례, 오류율, 고품질 파이프라인 패턴

조사일 2026-12-13. 모든 수치는 출처와 시점을 같이 적었다. 웹 검색·페이지 확인을 거쳤고, 이번에 직접 열어 보지 못한 것은 `확인 필요`로 표시했다.

## 1. AI 뉴스 제품은 출력을 어떻게 구성하고, 어디서 실패했나

### Takeaway
알려진 실패(Apple, Bloomberg, LA Times)는 모두 **원문에 없는 사실을 만들거나, 원문을 짧게 압축하다가 뜻이 바뀌거나, 출처를 엉뚱하게 붙인** 경우였다. 살아남은 제품(Particle, Semafor Signals)은 공통으로 기사를 **사건 단위로 묶고, 문장마다 출처 링크를 붙이고, 생성 결과를 원문과 다시 대조하는 단계**를 둔다. Artifact 는 품질 문제가 아니라 시장 크기 때문에 접었다.

### Cited Findings
- **Apple Intelligence 알림 요약 (2024-12 ~ 2025-01):** BBC 가 2024년 12월 항의했다. 요약이 루이지 맨지오니가 자살했다는 거짓 헤드라인을 만들고 이를 BBC News 발로 표시했기 때문이다. 아직 열리지도 않은 다트 결승에서 Luke Littler 가 우승했다고 쓴 사례도 있었다 — [MacRumors 2024-12-19](https://www.macrumors.com/2024/12/19/apple-faces-criticism-new-notification-summaries/), [Engadget](https://www.engadget.com/ai/apple-pauses-ai-notification-summaries-of-news-alerts-in-latest-ios-beta-195900023.html)
- Apple 은 iOS 18.3 베타(2025-01-16 보도)에서 뉴스·엔터테인먼트 앱의 요약을 껐다. 남은 요약은 이탤릭으로 표시하고 베타라는 경고를 붙였으며, 잠금화면에서 앱별로 끌 수 있게 했다 — [MacRumors 2025-01-16](https://www.macrumors.com/2025/01/16/ios-18-3-news-notifications-removed/), [TechRadar](https://www.techradar.com/phones/apple-quietly-fixes-a-major-apple-intelligence-bug). 요약 기능이 다시 켜진 날짜는 확인 필요.
- **Bloomberg (2025-01~03):** 2025년 1월부터 터미널 기사 상단에 AI 요약 3줄을 붙였다. NYT 는 연초 이후 정정한 요약이 최소 36건이라고 보도했다. 그중 하나는 3월 26일 관세 기사에서 관세 시행 **시점**을 틀린 경우다. Bloomberg 는 요약의 99%가 편집 기준을 충족한다고 밝혔다 — [Talking Biz News (NYT 인용)](https://talkingbiznews.com/media-news/bloomberg-has-a-rocky-start-with-ai-summaries/), [Washington Times 2025-03-29](https://m.washingtontimes.com/news/2025/mar/29/bloombergs-use-ai-summaries-articles-leads-numerous-corrections/)
- 같은 보도에 따르면 LA Times 도 KKK 관련 AI 설명 문구가 틀려서 내렸다 — [Talking Biz News](https://talkingbiznews.com/media-news/bloomberg-has-a-rocky-start-with-ai-summaries/)
- **Artifact (2024-01 종료 발표):** Systrom 은 시장이 계속 투자할 만큼 크지 않다고 판단했다고 밝혔다. 2023년 10월 신규 설치는 1.2만 건으로 정체돼 있었다. 기능을 계속 덧붙이면서 단순한 뉴스 앱이라는 원래 가치가 흐려졌다는 평도 있었다 — [Systrom 공지(Medium)](https://medium.com/artifact-news/shutting-down-artifact-1e70de46d419), [TechCrunch 2024-01-12](https://techcrunch.com/2024/01/12/instagram-co-founders-news-aggregation-startup-artifact-to-shut-down), [Engadget](https://www.engadget.com/instagrams-founders-are-shutting-down-artifact-their-year-old-news-app-233431390.html)
- **Particle 의 생성 방식:**
  - OpenAI·Cohere·Anthropic 모델을 쓰고, 요약마다 아래에 출처 링크를 단다 — [Particle 도움말](https://intercom.help/particlenews/en/articles/10113733-how-does-particle-use-ai), [TechCrunch 2025-05](https://techcrunch.com/2025/05/06/particle-brings-its-ai-powered-news-reader-to-the-web)
  - 검증은 세 단계다. 자동 평가(eval checks)를 거친 뒤, "Reality Check"에서 요약을 원문과 대조한다. 여기서 실패하면 다시 생성하고 다시 검사한다. 마지막으로 사람이 검토하고 사용자 신고를 받는다 — [Particle 도움말 "How does Particle ensure accuracy" 2025-01-22](https://intercom.help/particlenews/en/articles/10113736-how-does-particle-ensure-accuracy)
  - 제3자 글에 따르면 검증 모델은 판정마다 근거를 설명해야 하고, 헤드라인이 지나치게 단순화했다고 지적한 사례도 있다 — [onut.micro.blog 2025-02-20](https://onut.micro.blog/2025/02/20/particles-way-to-reduce-errors.html)
  - 출시 때 정확도 문제를 100건 중 1건에서 1만 건 중 1건으로 줄였다고 주장했다. **회사 자체 주장이고 독립 검증은 없다** — [TechCrunch 2024-11-12](https://techcrunch.com/2024/11/12/particle-launches-an-ai-news-app-to-help-publishers-instead-of-just-stealing-their-work)
  - 2024년 초에는 불릿 하나하나에 출처가 연결되지 않아 사실 확인이 어렵다는 지적이 있었다 — [TechCrunch 2024-02-29](https://techcrunch.com/2024/02/29/former-twitter-engineers-are-building-particle-an-ai-powered-news-reader/)
- **Semafor Signals (2024-02, Microsoft 후원):** AI 는 여러 언어·지역의 출처를 **찾는 데**만 쓴다. 출처 검증과 요약 작성은 편집자가 하고, 원문을 인용·링크한다 — [Semafor 소개글](https://semafor.com/article/02/05/2024/introducing-semafor-signals). Press Gazette 가 첫 화면 12개 기사를 세어 보니 인용한 62개 출처 중 미국·영국·호주 밖은 15개였다(출처 다양성 비판) — [Press Gazette](https://pressgazette.co.uk/publishers/digital-journalism/semafor-microsoft-signals-ai/)
- **네이버:** 뉴스 본문 AI 요약을 개선해, 문장을 그대로 뽑던 방식에서 핵심을 다시 써서 요약하는 방식으로 바꿨다. 요약할 때 원문을 저장하거나 학습에 쓰지 않는다고 밝혔다 — [아이뉴스24](https://www.inews24.com/view/1908856). 검색 요약 'AI 브리핑'은 2025-03-27 출시 — [뉴시스](https://www.newsis.com/view/NISX20250324_0003109939). 국내 논쟁은 사실 오류보다 **저작권과 언론사 트래픽 감소**에 쏠려 있다(2025-10 국정감사) — [헤럴드경제](https://www.heraldk.com/article/2025101523400127584), [기자협회보](https://journalist.or.kr/news/article.html?no=59661)

### Inferences
- 사고 사례에서 공통으로 틀린 항목은 **시점, 결과(아직 안 일어난 일을 일어났다고 씀), 귀속(누가 말했나)**이다. 맵샷 브리핑의 검증 체크리스트도 이 세 가지부터 잡으면 된다.
- Apple 사례는 짧게 압축할수록 뜻이 바뀌기 쉽다는 것을 보여준다. 1~2문장짜리 스니펫을 다시 요약하는 맵샷 구조는 이 위험이 크다. 스니펫에 없는 사실을 더하지 못하게 하는 제약이 가장 중요하다.
- Semafor 모델(AI 가 찾고, 쓰기는 통제된 범위 안에서)이 1인 운영에 맞게 줄이면 "AI 는 고르고 묶고, 쓰는 단계는 추출한 사실만 쓴다"가 된다.

### Gaps
- Perplexity Discover/Pages, Google News·Discover AI 요약, Yahoo News 앱 AI 요약, Ground News 의 내부 파이프라인을 설명한 1차 엔지니어링 자료는 찾지 못했다(이번 조사의 도구 호출 한도 안에서).
- Particle 블로그 글 "3 ways Particle detects and avoids hallucinations"의 원문 URL 은 확인하지 못했다.
- 다음/카카오 AI 요약의 구체적 오류 사례나 정책 문서는 찾지 못했다.
- Axios·Reuters·AP 의 AI 요약 정책 원문은 이번에 확인하지 못했다(확인 필요).

## 2. 오류율 근거: 어떤 오류가 많은가

### Takeaway
AI 어시스턴트의 뉴스 답변은 2025년 대규모 감사에서 **45%가 중대한 문제를 하나 이상** 안고 있었다. 가장 많은 오류는 **출처·귀속 문제(31%)**였고, 정확성 오류(20%, 지어낸 세부사항·오래된 정보)가 뒤를 이었다. **Gemini 가 76%로 가장 나빴다.** 맵샷이 Gemini 를 쓰므로 바로 관련 있는 수치다. 여러 문서를 함께 요약하면 원문에 없는 내용이 늘고, 요약 **뒷부분**과 **관련 정보가 없을 때** 특히 심해진다.

### Cited Findings
- **EBU/BBC 공동 조사 (2025-10):**
  - 22개 공영방송, 18개국, 14개 언어로 ChatGPT·Copilot·Gemini·Perplexity 의 답변 3,000건 이상을 평가했다.
  - 45%에 중대한 문제가 하나 이상, 31%에 심각한 출처 문제(누락·오도·잘못된 귀속), 20%에 중대한 정확성 문제(지어낸 세부사항, 오래된 정보)가 있었다.
  - Gemini 는 76%로 다른 어시스턴트의 두 배 이상이었고, 주원인은 출처 처리였다.
  - 출처: [EBU 보도자료](https://www.ebu.ch/news/2025/10/ai-s-systemic-distortion-of-news-is-consistent-across-languages-and-territories-international-study-by-public-service-broadcaste), [EBU 보고서 페이지](https://www.ebu.ch/research/open/report/news-integrity-in-ai-assistants)
  - Reuters 보도는 Gemini 응답의 72%에 **출처** 관련 중대 문제가 있다고 썼다(76%는 모든 문제 유형 합계라 서로 다른 지표다) — [Yahoo/Reuters](https://www.yahoo.com/news/articles/ai-assistants-widespread-errors-news-220841474.html)
- BBC 만 따로 집계한 수치는 2025년 2월 51%에서 10월 37%로 줄었다고 Heise 가 보도했다 — [heise](https://heise.de/-10798062)
- EBU 는 "좋은 AI 뉴스 답변이란 무엇인가"와 "고쳐야 할 문제"를 다룬 News Integrity in AI Assistants Toolkit 을 공개했다 — [EBU 보도자료](https://www.ebu.ch/news/2025/10/ai-s-systemic-distortion-of-news-is-consistent-across-languages-and-territories-international-study-by-public-service-broadcaste). 툴킷의 평가 기준 원문은 맵샷 평가 루브릭의 참고 자료로 볼 만하다(이번에 원문 미확인).
- **BBC 1차 조사 (2025-02, 2024-12 수행, 질문 100개):**
  - 51%에 중대한 문제가 있었다.
  - BBC 기사를 인용한 답변의 19%에 사실 오류(잘못된 진술, **숫자, 날짜**)가 있었다.
  - BBC 기사에서 가져온 인용문의 13%는 원문과 다르거나 원문에 없었다.
  - 출처: [The Register 2025-02-12](https://www.theregister.com/2025/02/12/bbc_ai_news_accuracy/), [Press Gazette](https://pressgazette.co.uk/platforms/ai-chatbots-news-bbc/)
- **다문서 요약 환각 (Belem et al., NAACL 2025 Findings, arXiv 2410.13961):**
  - 평균적으로 요약 내용의 최대 75%가 원문에 없는 내용이었다.
  - 환각은 요약 **뒷부분**에서 더 자주 나왔다.
  - 주제와 관련된 정보가 문서에 없는데도 요약을 시키면, gpt-3.5-turbo 는 약 79%, GPT-4o 는 약 44% 비율로 그래도 요약을 만들어 냈다.
  - 생성된 인사이트 700여 개를 사람이 검토했더니, 오류 대부분은 **지시 불이행**과 **지나치게 일반적인 인사이트**였다.
  - 단순한 사후 보정으로는 환각이 조금밖에 줄지 않았다.
  - 출처: [arXiv 2410.13961](https://arxiv.org/abs/2410.13961)

### Inferences
- 맵샷의 증상 두 가지가 이 논문과 그대로 맞는다. "3~6개 섹션을 반드시 채워라"는 지시는 관련 정보가 없을 때 억지로 생성하게 만들고, 그 결과가 무관한 기사 묶기다. 마무리 문단의 "지켜볼 만하다" 같은 상투어는 요약 뒷부분에 일반적인 문장이 몰리는 현상이다. 섹션과 항목 수를 가변으로 바꾸고, "해당 없음"을 정상 출력으로 허용하면 이 두 위험이 같이 줄어든다.
- 맵샷이 쓰는 Gemini 가 감사에서 **출처 처리** 점수가 가장 낮았다. 따라서 모델이 출처를 직접 쓰게 하지 말고, 입력 항목 ID 를 인용하게 한 뒤 **코드에서 ID 를 링크로 바꾸는** 방식이 안전하다. 어시스턴트 감사(검색과 답변을 함께 평가)와 맵샷의 요약 작업은 조건이 다르다는 점은 감안해야 한다(추정).
- 숫자·날짜 오류는 규칙으로 검사할 수 있다. 출력에 나온 숫자와 날짜가 입력 스니펫에 문자열로 있는지 대조하면 된다. 기존 후평가에 넣기 쉬운 항목이다.

### Gaps
- 한국어 뉴스 요약 오류율을 측정한 국내 감사 자료는 찾지 못했다.
- 다문서 요약 논문이 오류 유형으로 "사건 병합(서로 다른 기사를 하나로 합침)"을 따로 집계했는지는 원문을 열어 보지 못해 확인하지 못했다.

## 3. 파이프라인 패턴: 선별 → 묶기 → 순위 → 작성 → 검증

### Takeaway
실무 사례는 모두 **싸고 결정적인 필터 → 임베딩 군집 → 저가 LLM 관련성 판정 → 묶음 단위로 작성** 순서다. LLM 이 처음부터 원자료 전체를 보지 않게 하는 것이 핵심이다. 생성 뒤에 원문과 대조하고, 실패하면 다시 생성하는 루프(Particle)가 품질의 마지막 방어선이다.

### Cited Findings
- **실무 파이프라인 예 (지정학 이벤트 파이프라인):**
  - 중복은 두 번 걸러낸다. URL 이 같은 것을 먼저 빼고, 정규화한 제목의 해시로 같은 기사의 전재본을 뺀다.
  - 그다음 임베딩으로 군집을 만들고(코사인 임계값 0.72), LLM 은 이미 묶인 군집만 본다.
  - 첫 LLM 단계는 gpt-4o-mini 로 하는 저가 관련성 판정이다.
  - LLM 비용은 하루 몇 달러 수준이고, 임베딩은 로컬(Ollama)에서 돌려 무료다.
  - 출처: [DEV Community](https://dev.to/pixari/how-i-built-a-real-time-geopolitical-event-pipeline-with-embeddings-and-llms-221p)
- **n8n 템플릿:** RSS 수집 → 무료 키워드 규칙으로 명백한 잡음 제거 → 임베딩으로 같은 사건 묶기 → 군집마다 대표 기사 1건만 LLM 판정. 같은 사건을 두 번 판정하지 않게 하는 구조다 — [n8n workflow 17445](https://n8n.io/workflows/17445-filter-and-deduplicate-ai-news-with-google-sheets-openai-and-hugging-face/)
- **연구 근거:**
  - 사건 단위 묶기는 주제 군집과 다르다. "비슷한 내용"이 아니라 "같은 사건"을 묶어야 한다 — [arXiv 2508.08272 (2025)](https://arxiv.org/html/2508.08272v1)
  - LLM 으로 군집을 만들면 규모가 커질수록 비싸다. 그래서 문장 임베딩과 그래프 군집을 쓴다 — [JRC](https://publications.jrc.ec.europa.eu/repository/handle/JRC144479)
  - 군집 크기(여러 언론이 같은 사건을 다룬 정도)는 LLM 이 매긴 중요도와 상관이 있었다. 그래서 LLM 대신 군집으로 중요 뉴스를 고르거나, 덜 중요한 기사를 걸러내는 데 쓸 수 있다고 본다 — 검색 결과에 인용된 연구, 원문 URL 확인 필요([arXiv 2406.10552](https://arxiv.org/pdf/2406.10552) 또는 관련 논문 중 하나로 추정)
- **생성 뒤 원문 대조와 재생성:** Particle 의 Reality Check(원문과 대조 → 실패하면 재생성 → 재검사)와 근거를 설명하게 하는 판정 — [Particle 도움말](https://intercom.help/particlenews/en/articles/10113736-how-does-particle-ensure-accuracy), [onut.micro.blog](https://onut.micro.blog/2025/02/20/particles-way-to-reduce-errors.html)
- **사람이 고르고 AI 가 돕는 구조:** Semafor Signals 는 출처 탐색에만 AI 를 쓰고, 원문 링크를 반드시 붙인다 — [Semafor](https://semafor.com/article/02/05/2024/introducing-semafor-signals)
- **편집 방향:** Reuters Institute 패널 글의 제목은 AI 가 "더 적지만 더 잘 쓴 기사"로 이어질 수 있다는 것이다 — [Reuters Institute](https://reutersinstitute.politics.ox.ac.uk/news/ai-could-lead-fewer-and-better-told-stories-our-panel-navigating-fast-changing-news-ecosystem)(본문은 확인하지 않았고 제목만 근거로 씀)

### Inferences — 맵샷에 맞춘 권장 순서(모두 추정, 그림자 운영으로 검증 필요)
1. **결정적 필터 (LLM 없음):**
   - URL·제목 해시로 중복을 지운다.
   - 블랙리스트 키워드(백화점, 크리스마스, 출시, 자격증 등)로 거른다.
   - 언론사 허용·차단 목록을 둔다.
   - 키워드 검색이 시끄러운 문제는 검색어를 늘리기보다 **출처를 좁히는 쪽**이 효과가 크다. 국토부 보도자료처럼 1차 출처를 우선하고, 전문지 RSS 를 쓴다. 다만 RSS 사용이 약관상 가능한지는 확인 필요.
2. **관련성 분류 (Flash-Lite 1회, 일괄):**
   - 20~50건을 한 번에 넣고, 항목마다 `{id, 관련 여부, 이유 한 줄, 카테고리}` JSON 을 받는다.
   - 무관한 기사를 작성 단계 **전에** 빼는 것이 섹션 억지 채우기를 막는 가장 직접적인 방법이다.
3. **사건 단위 묶기:**
   - 임베딩으로 같은 사건을 묶는다. 하루 20~50건이라면 LLM 분류 단계에서 "같은 사건 id 묶기"까지 같이 시켜도 된다.
4. **순위:**
   - 명시적 기준으로 점수를 매긴다. 예: 1차 출처 여부, 묶인 기사 수, 정책·예산·법령 변화 여부, 지역 구체성.
   - 상위 N 개만 쓰고, N 은 가변(0~6)으로 둔다. 기사가 적은 날은 짧게 내보내는 것을 정상으로 본다.
5. **추출 후 작성:**
   - 먼저 항목마다 `{누가, 어디서, 무엇을, 얼마, 언제, 출처 id}`를 원문 문자열에서 추출한다.
   - 작성 단계에는 이 추출 결과만 넘긴다. 추출에 없는 필드는 쓰지 않는다.
   - 출처는 모델이 쓰지 않고 id 로만 인용하게 한 뒤, 코드에서 링크로 바꾼다.
6. **검증:**
   - 규칙으로 검사한다. 숫자·날짜·고유명사가 입력에 있는지, 금지 상투어가 있는지, 섹션에 들어간 항목 수가 몇 개인지.
   - LLM 으로 문장별 근거 대조를 한다.
   - 실패하면 그 항목만 다시 생성하거나 뺀다. 브리핑 전체를 다시 만들지 않는다.

### Gaps
- Perplexity 와 Particle 이 군집·순위를 어떻게 매기는지 공개한 엔지니어링 블로그는 찾지 못했다.
- 국내 도시계획 전문지(국토일보 등)의 RSS 제공 여부와 이용 약관은 조사하지 않았다(다른 조사 범위일 수 있다).

## 4. LLM 이 쓰는 뉴스의 문체: 상투어·일반론 줄이기

### Takeaway
다문서 요약에서 사람이 확인한 오류의 큰 몫이 **"지나치게 일반적인 인사이트"**였다. 그래서 상투어는 문체 문제이기도 하지만 **정확성 문제**이기도 하다. 독자는 AI 가 혼자 만든 뉴스를 불편해하고, 사람이 주도한 뉴스는 받아들인다. 사람이 고르고 책임진다는 신호를 주는 것이 신뢰에 중요하다.

### Cited Findings
- 다문서 요약 오류 대부분은 지시 불이행과 지나치게 일반적인 인사이트였다 — [arXiv 2410.13961](https://arxiv.org/abs/2410.13961)
- Reuters Institute "Generative AI and News Report 2025"(2025-10, 6개국) 응답자의 편안함 수준 — [Nieman Lab 2025-10](https://www.niemanlab.org/2025/10/people-are-using-chatgpt-twice-as-much-as-they-were-last-year-theyre-still-just-as-skeptical-of-ai-in-news/), [journalism.co.uk](https://www.journalism.co.uk/what-the-public-wants-seven-opportunities-for-newsrooms-in-the-age-of-generative-ai/):

  | 제작 방식 | 편안하다는 응답 |
  |---|---|
  | AI 가 전부 만든 뉴스 | 12% |
  | AI 가 만들고 사람이 개입한 뉴스 | 21% |
  | 사람이 주도하고 AI 가 일부 도운 뉴스 | 43% |
  | 사람이 전부 만든 뉴스 | 62% |

  같은 조사에서 AI 로 뉴스를 얻는 비율은 3%에서 6%로 늘었다.
- Digital News Report 2025(2025-06): 뉴스 신뢰는 3년째 40%에 머물렀다. 응답자는 언론이 신뢰를 얻는 가장 좋은 방법으로 정확성, 투명성, 독자적 취재를 꼽았다 — [Reuters Institute DNR 2025](https://reutersinstitute.politics.ox.ac.uk/digital-news-report/2025/dnr-executive-summary)
- Apple 은 사고 뒤 AI 요약을 이탤릭으로 표시하고 베타 경고를 붙였다(AI 생성임을 드러냄) — [TechRadar](https://www.techradar.com/phones/apple-quietly-fixes-a-major-apple-intelligence-bug)

### Inferences — 프롬프트·규칙 권장(추정)
- **금지어 목록을 규칙 검사로 둔다.** 예: "주목된다", "귀추가 주목", "지켜볼 필요", "기대를 모은다", "다양한", "본격화", 도입·마무리 인사. 금지어가 나오면 해당 문장을 지우거나 다시 생성한다. 프롬프트에 넣는 것만으로는 부족하고, 사후 검사가 같이 있어야 효과가 있다.
- **구체성 요건:** 항목마다 주체(기관명), 장소(시·군·구 이상), 수치나 날짜 중 최소 2개가 있어야 한다. 채우지 못하면 그 항목을 뺀다.
- **제목 공식:** "[주체]가 [어디]에서 [무엇]을 [동사]" 형태로 쓰고, 수식어를 금지한다.
- **도입·마무리 문단을 없앤다.** 카테고리 섹션도 고정하지 않고, 실제로 있는 항목만으로 구성한다.
- **용어 해설:** 최근 N 일 동안 해설한 용어 목록을 저장해 두고 제외 목록으로 넘긴다. "도시재생"처럼 기본적인 용어는 영구 제외 목록에 넣는다.
- **AI 생성 표시와 원문 링크:** 신뢰 데이터를 보면 "AI 가 썼다"를 숨기는 것보다, 선별 기준과 원문 링크를 드러내는 편이 낫다.

### Gaps
- 한국어 기사체에서 LLM 상투어가 얼마나 자주 나오는지 측정한 자료는 찾지 못했다. 맵샷의 기존 브리핑 로그로 직접 세는 것이 가장 정확하다.

## 5. 평가: 품질을 어떻게 재나, LLM 심판의 함정

### Takeaway
LLM 심판은 **긴 답을 선호하고(verbosity), 제시 순서에 영향을 받고(position), 자기 모델 계열을 선호한다(self-preference)**. 맵샷처럼 Gemini 로 쓰고 Gemini 로 채점하면 자기 선호 편향이 생긴다. 규칙 검사 + 다른 계열 모델 심판 또는 사람 라벨 소량 대조 + 순서를 바꾼 비교가 기본이다. 바꾸기 전에는 그림자 운영(같은 날 입력으로 기존 방식과 새 방식을 둘 다 만들어 비교)이 표준이다.

### Cited Findings
- 심판의 주요 편향(장황함, 자기 선호, 위치)과 완화책(길이 통제 승률, 순서 교환 테스트, 사람 라벨로 검증) — [LLMs-as-Judges 서베이 arXiv 2412.05579](https://arxiv.org/pdf/2412.05579), [Self-Preference Bias arXiv 2410.21819](https://arxiv.org/pdf/2410.21819)
- 요약 쌍 비교 판정에서 위치·장황함·자기 선호 편향을 측정하고, "동등" 선택지와 반성형 판정을 완화책으로 비교한 논문 — [arXiv 2611.37292](https://arxiv.org/pdf/2611.37292) (**ID 가 이례적이라 실존 여부 확인 필요**)
- TofuEval(2024): 주제 중심 대화 요약에서 LLM 기반 평가자보다 LLM 이 아닌 지표가 모든 오류 유형을 더 잘 잡았다 — [arXiv 2402.13249](https://arxiv.org/pdf/2402.13249v1)
- FIB 는 LLM 23개의 뉴스 요약 사실 일관성을 평가한 벤치마크다(2022, 단일 문서) — [arXiv 2211.08412](https://arxiv.org/pdf/2211.08412)
- 사실 일관성 지표 QAGS(질문·답변 기반), SummaC(NLI 기반), FActScore(원자 사실 단위 정밀도)는 표준 지표로 널리 쓰인다. **이번 조사에서 원문을 열지 않았다. 사전 지식에 근거하므로 확인 필요:** [QAGS arXiv 2004.04228](https://arxiv.org/abs/2004.04228), [SummaC arXiv 2111.09525](https://arxiv.org/abs/2111.09525), [FActScore arXiv 2305.14251](https://arxiv.org/abs/2305.14251)

### Inferences
- **FActScore 방식을 맵샷에 맞게 줄이면:**
  - 브리핑을 원자 사실로 쪼갠다.
  - 각 사실이 어느 입력 항목 id 로 뒷받침되는지 판정한다.
  - "근거 있는 사실 / 전체 사실" 비율을 매일 기록한다.
  - 추출 후 작성 구조에서는 사실과 출처 id 가 이미 짝지어져 있어서 이 계산이 싸다.
- **한국어 NLI 기반 지표(SummaC 계열)는 쓸 만한 모델이 마땅치 않을 수 있다.** 그래서 LLM 대조 + 규칙(숫자·날짜·고유명사가 입력에 있는지)을 같이 쓰는 편이 현실적이다(추정).
- **심판 모델:**
  - 작성 모델과 다른 계열을 쓰거나, 최소한 다른 프롬프트와 다른 온도로 판정한다.
  - 주 1회 10건 정도를 사람이 라벨링해 심판과 일치율을 본다.
- **그림자 운영:**
  - 1~2주 동안 기존 방식과 새 방식을 둘 다 생성하고, 새 방식은 공개하지 않는다.
  - 지표 예: 무관 항목 수, 근거 비율, 금지어 수, 항목당 구체성 점수, 사람의 쌍대 선호(A/B 순서를 무작위로).

### Gaps
- 상용 뉴스 제품(Particle, Bloomberg)의 평가 지표나 합격 기준 수치는 공개되지 않았다. Bloomberg 의 "99%가 편집 기준 충족"만 있다.

## 6. 비용: 저가 모델로 여러 단계를 돌릴 때

### Takeaway
Gemini 2.5 Flash-Lite 는 입력 100만 토큰당 $0.10, 출력 $0.40 이다(2025 출시가). 하루 20~50건 규모에서는 단계를 4~5개로 늘려도 **월 수십 센트~1달러 수준**으로 추정되므로, 비용은 단계를 늘리는 데 걸림돌이 아니다.

### Cited Findings
- Gemini 2.5 Flash-Lite 가격과 할인 요금 — [SiliconANGLE 2025-06](https://siliconangle.com/?p=700895), [Developers Digest (ai.google.dev 인용)](https://www.developersdigest.tech/models/gemini-2-5-flash-lite). 현재 가격은 [ai.google.dev/pricing](https://ai.google.dev/pricing) 에서 확인 필요:

  | 구분 | 입력 / 100만 토큰 | 출력 / 100만 토큰 |
  |---|---|---|
  | 표준 | $0.10 | $0.40 |
  | 배치 | $0.05 | $0.20 |
  | 캐시 읽기 | $0.01 | — |

- 비슷한 규모의 파이프라인(저가 모델로 관련성 판정 → 묶음 → 작성) 운영 비용이 하루 몇 달러 수준이라는 사례가 있다. 이 사례는 처리량이 훨씬 많은 실시간 파이프라인이다 — [DEV Community](https://dev.to/pixari/how-i-built-a-real-time-geopolitical-event-pipeline-with-embeddings-and-llms-221p)

### Inferences — 토큰 추정(직접 계산, 측정 아님)
- **입력:** 한국어 제목 + 스니펫 1건은 약 100~200 토큰이다. 50건이면 약 5천~1만 토큰. 국토부 보도자료 전문 몇 건을 더하면 1~3만 토큰.
- **단계별 추정:**

  | 단계 | 입력 | 출력 | 비용 |
  |---|---|---|---|
  | 분류(관련성) | 약 1만 | 약 2천 | 약 $0.002 |
  | 추출 | 약 2만 | 약 3천 | 약 $0.003 |
  | 작성(Flash, 품질 우선) | 약 5천 | 약 2천 | 1센트 미만 |
  | 검증 | 약 1만 | 약 1천 | 약 $0.0015 |

- **합계:** 하루 1~2센트, 월 1달러 미만으로 추정한다. 재생성을 넣어도 몇 배 수준이다.
- 결론적으로 **작성 단계에만 상위 모델(2.5 Flash 또는 Pro)을 쓰고 나머지는 Flash-Lite** 로 돌리는 구성이 비용상 무리가 없다. 다만 Gemini 2.5 Flash 와 Pro 의 현재 가격은 이번에 확인하지 않았다(확인 필요).

### Gaps
- Gemini 2.5 Flash 와 Pro 의 2026-12 기준 가격, 2.5 계열 지원 종료 일정은 확인하지 못했다.
- 한국어 토큰화 비율(글자당 토큰 수)을 Gemini 토크나이저로 실측하지 않았다. 맵샷 로그의 usage 필드로 실측하는 것을 권한다.
