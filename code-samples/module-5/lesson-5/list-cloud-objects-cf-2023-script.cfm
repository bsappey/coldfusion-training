<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: List cloud objects (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - List objects (script) --->
<cfscript>
    listPath = "s3://my-app-bucket/uploads/";
    qList = directoryList(listPath, false, "query");
    for (i = 1; i <= qList.recordCount; i++) {
        writeOutput("<li>" & encodeForHTML(qList.name[i]) & " (" & qList.type[i] & ")</li>");
    }
</cfscript>
