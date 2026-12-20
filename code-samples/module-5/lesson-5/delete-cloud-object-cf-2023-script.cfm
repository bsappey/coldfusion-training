<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: Delete cloud object (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - Delete object (script) --->
<cfscript>
    objectPath = "s3://my-app-bucket/uploads/old-file.txt";
    fileDelete(objectPath);
</cfscript>
