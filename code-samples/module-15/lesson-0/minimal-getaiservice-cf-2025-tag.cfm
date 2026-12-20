<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: Minimal getAIService (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatModel = getChatModel(application.chatConfig)>
<cfset aiServiceConfig = { chatModel: chatModel }>
<cfset aiService = getAIService(aiServiceConfig)>
<cfset response = aiService.chat("What is the capital of Japan?")>
