<!---
  Auto-generated from modules-data.js (getModule13Data)
  codeTitle: Vendor-neutral getChatModel (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ - Config drives provider --->
<cfset chatConfig = {
    provider: "openAi",
    apiKey: application.apiKey,
    modelName: "gpt-4o-mini",
    temperature: 0.7
}>
<cfset chatModel = getChatModel(chatConfig)>
<cfset response = chatModel.chat("Hello")>
