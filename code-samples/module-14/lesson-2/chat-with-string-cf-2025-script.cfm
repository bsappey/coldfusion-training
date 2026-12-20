<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: .chat() with string (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
response = chatModel.chat("Explain quantum computing in one sentence.");
writeOutput(encodeForHTML(response.message));
</cfscript>
