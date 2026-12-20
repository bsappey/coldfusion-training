<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: ChatMemory config (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatMemory = { type: "messageWindowChatMemory", maxMessages: 20, perUser: true };
aiServiceConfig = { chatModel: chatModel, chatMemory: chatMemory };
aiService = getAIService(aiServiceConfig);
response = aiService.chat("What is my name?", "user123");
</cfscript>
