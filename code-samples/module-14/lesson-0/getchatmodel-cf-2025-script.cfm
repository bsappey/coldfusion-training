<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: getChatModel (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatConfig = { provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.7 };
chatModel = getChatModel(chatConfig);
</cfscript>
