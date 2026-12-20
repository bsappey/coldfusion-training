<!---
  Auto-generated from modules-data.js (getModule13Data)
  codeTitle: Minimal chat workflow (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatConfig = { provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.7 };
chatModel = getChatModel(chatConfig);
response = chatModel.chat("Explain quantum computing in one sentence.");
writeOutput(encodeForHTML(response.message));
</cfscript>
