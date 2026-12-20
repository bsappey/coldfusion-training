<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: getPrompt (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025.1+ --->
<cfscript>
promptParams = { name: "explain-code", arguments: { code: "<cfquery ...>", language: "coldfusion" } };
promptDef = client.getPrompt(promptParams);
writeDump(promptDef);
</cfscript>
