<!---
  Auto-generated from modules-data.js (getModule22Data)
  codeTitle: Chat model performance limits (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// CF 2025+ — performance-oriented chat config
chatConfig = {
    provider: "openAi",
    apiKey: application.apiKey,
    modelName: "gpt-4o-mini",
    temperature: 0.3,
    maxTokens: 512,
    timeout: 60000,
    maxRetries: 2
};
chatModel = getChatModel(chatConfig);
</cfscript>
