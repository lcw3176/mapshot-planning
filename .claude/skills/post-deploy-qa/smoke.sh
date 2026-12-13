#!/bin/bash
# 배포 후 점검 0번(배포 확인) 중 curl 로 끝나는 항목. 읽기만 한다(GET).
# 템플릿(/map/**)은 요청 수 제한이 걸려 있어 여기서 부르지 않는다(rules/post-deploy-qa.md 원칙).
set -u
fail=0
check () {
  local name=$1 url=$2 want_type=$3
  local res code type
  res=$(curl -s -o /dev/null -w '%{http_code} %{content_type}' --max-time 15 "$url")
  code=${res%% *}; type=${res#* }
  if [ "$code" = "200" ] && [[ "$type" == *"$want_type"* ]]; then
    echo "OK   $name ($code $type)"
  else
    echo "FAIL $name ($res) $url"; fail=1
  fi
}
check "프론트 첫 화면"        "https://kmapshot.com"                          "text/html"
check "도시뉴스 목록 API"     "https://api.kmapshot.com/news/list?page=1"     "application/json"
check "도시소식 지도 API(7일)" "https://api.kmapshot.com/news/map?days=7"      "application/json"
check "없는 경로는 SPA 로"     "https://kmapshot.com/없는-페이지"               "text/html"
exit $fail
