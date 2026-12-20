<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: ChatMemory config (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatMemory = {
    type: "messageWindowChatMemory",
    maxMessages: 20,
    perUser: true
}>
<cfset aiServiceConfig = { chatModel: chatModel, chatMemory: chatMemory }>
<cfset aiService = getAIService(aiServiceConfig)>
<cfset response = aiService.chat("What is my name?", "user123")>
