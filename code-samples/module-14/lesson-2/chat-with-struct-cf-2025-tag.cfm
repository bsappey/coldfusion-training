<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: .chat() with struct (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset chatRequest = {
    systemMessage: "You are a code converter.",
    userMessage: { message: "Convert 'console.log(x)' to ColdFusion." }
}>
<cfset response = chatModel.chat(chatRequest)>
<cfoutput>#encodeForHTML(response.message)#</cfoutput>
