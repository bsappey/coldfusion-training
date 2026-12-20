<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: responseFormat (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatConfig = { provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0, responseFormat: "json" };
chatModel = getChatModel(chatConfig);
response = chatModel.chat('Return JSON: { "status": "ok", "count": 1 }');
</cfscript>
