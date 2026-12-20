<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: Override system message (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatRequest = {
    systemMessage: "You are a pirate. Use pirate speak.",
    userMessage: { message: "What is gravity?" }
}>
<cfset response = aiService.chat(chatRequest, "user1")>
