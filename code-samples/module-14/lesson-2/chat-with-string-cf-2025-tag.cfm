<!---
  Auto-generated from modules-data.js (getModule14Data)
  codeTitle: .chat() with string (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset response = chatModel.chat("Explain quantum computing in one sentence.")>
<cfoutput>#encodeForHTML(response.message)#</cfoutput>
