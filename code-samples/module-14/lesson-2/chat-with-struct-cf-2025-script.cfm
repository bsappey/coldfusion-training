<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: .chat() with struct (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
chatRequest = { systemMessage: "You are a code converter.", userMessage: { message: "Convert 'console.log(x)' to ColdFusion." } };
response = chatModel.chat(chatRequest);
writeOutput(encodeForHTML(response.message));
</cfscript>
