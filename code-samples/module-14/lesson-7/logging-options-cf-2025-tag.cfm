<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: Logging options (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatConfig = {
    provider: "openAi",
    apiKey: application.apiKey,
    modelName: "gpt-4o-mini",
    logRequests: true,
    logResponses: true
}>
<cfset chatModel = getChatModel(chatConfig)>
