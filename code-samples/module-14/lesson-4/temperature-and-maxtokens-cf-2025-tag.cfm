<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: Temperature and maxTokens (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatConfig = {
    provider: "openAi",
    apiKey: application.apiKey,
    modelName: "gpt-4o-mini",
    temperature: 0.2,
    maxTokens: 1024
}>
<cfset chatModel = getChatModel(chatConfig)>
