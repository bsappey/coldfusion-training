<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: readResource (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
uri = "file:///logs/app.log";
if (client.isResourceReadable(uri)) { resData = client.readResource(uri); logText = resData.contents[1].text ?: ""; }
</cfscript>
