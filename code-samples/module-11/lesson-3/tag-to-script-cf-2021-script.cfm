<!---
  Auto-generated from modules-data.js (getModule11Data)
  codeTitle: Tag to script (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
<!--- Script: modern equivalent --->
q = queryExecute("SELECT id, name FROM users WHERE active = 1", {}, { datasource: "mydsn" });
</cfscript>
