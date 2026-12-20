<!---
  Auto-generated from modules-data.js (getModule23Data)
  codeTitle: Multi-model routing by task (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ — route by task type --->
<cfscript>
    taskType = "fast"; // or "deep"
    if (taskType == "fast") {
        chatConfig = { provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.2, maxTokens: 512 };
    } else {
        chatConfig = { provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o", temperature: 0.7, maxTokens: 4096 };
    }
    chatModel = getChatModel(chatConfig);
</cfscript>
