<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: System + user message (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatRequest = {
    systemMessage: "You are a helpful ColdFusion assistant. Be concise and accurate.",
    userMessage: { message: "Explain the difference between GPT-4o and GPT-4o-mini." }
}>
<cfset response = chatModel.chat(chatRequest)>
