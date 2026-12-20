<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: Minimal getAIService (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatModel = getChatModel(application.chatConfig);
aiServiceConfig = { chatModel: chatModel };
aiService = getAIService(aiServiceConfig);
response = aiService.chat("What is the capital of Japan?");
</cfscript>
