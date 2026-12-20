<!---
  Auto-generated from modules-data.js (getModule8Data)
  codeTitle: Multiple Exception Handling (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Multiple Exception Handling (CF 2025+) --->
<cftry>
    <!--- Code that might throw exceptions --->
    <cfset result = riskyOperation()>
    
    <cfcatch type="DatabaseException|FileNotFoundException|CustomException">
        <!--- Handle multiple exception types --->
        <cfoutput>Error: #cfcatch.message#</cfoutput>
    </cfcatch>
</cftry>
