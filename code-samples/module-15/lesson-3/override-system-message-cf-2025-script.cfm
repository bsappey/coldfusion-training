<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: Override system message (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatRequest = { systemMessage: "You are a pirate. Use pirate speak.", userMessage: { message: "What is gravity?" } };
response = aiService.chat(chatRequest, "user1");
</cfscript>
