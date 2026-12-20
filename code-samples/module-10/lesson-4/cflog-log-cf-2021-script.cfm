<!---
  Auto-generated from modules-data.js (getModule10Data)
  codeTitle: cflog / log() (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - log() --->
<cfscript>
    log(text: "User " & session.userId & " submitted form", type: "information");
    log(text: e.message, type: "error", file: "payments");
</cfscript>
