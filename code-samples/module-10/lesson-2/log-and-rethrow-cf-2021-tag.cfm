<!---
  Auto-generated from modules-data.js (getModule10Data)
  codeTitle: Log and rethrow (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Log and rethrow --->
<cfcatch type="any">
    <cflog text="#cfcatch.message# #cfcatch.detail#" type="error" file="myapp">
    <cfrethrow>
</cfcatch>
