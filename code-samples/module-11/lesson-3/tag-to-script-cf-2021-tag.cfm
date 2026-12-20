<!---
  Auto-generated from modules-data.js (getModule11Data)
  codeTitle: Tag to script (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Tag: old style --->
<cfset q = "">
<cfquery name="q" datasource="mydsn">
    SELECT id, name FROM users WHERE active = 1
</cfquery>
