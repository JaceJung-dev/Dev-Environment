return {
  -- ltex-ls 16.0.0은 JDK 24 이상에서 LanguageTool 문법 규칙(grammar.xml)을 읽을 때
  -- jdk.xml.totalEntitySizeLimit(기본 100,000) 제한에 걸려 "Could not activate rules"로
  -- 종료된다. 런처 스크립트가 JAVA_OPTS를 그대로 JVM에 전달하므로 여기서 제한을 해제한다.
  cmd_env = {
    JAVA_OPTS = "-Djdk.xml.totalEntitySizeLimit=0",
  },
  filetypes = { "markdown", "text" },
  settings = {
    ltex = {
      language = "en-US",
      -- additionalRules.motherTongue 는 LanguageTool이 지원하는 언어만 지정할 수 있다.
      -- 한국어(ko-KR)는 지원 목록에 없어서 지정하면 LanguageTool 재초기화가 조용히 실패하고
      -- 이후 어떤 진단도 오지 않으므로 설정하지 않는다.
    },
  },
}
