<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: callTool() (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025.1+ --->
<cfscript>
toolName = "get_weather";
toolParams = { location: "New York" };
result = client.callTool(toolName, toolParams);
writeDump(result);
</cfscript>
