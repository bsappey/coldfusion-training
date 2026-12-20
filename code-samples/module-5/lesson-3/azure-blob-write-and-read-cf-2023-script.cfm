<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: Azure Blob write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - Azure Blob write and read (script) --->
<cfscript>
    container = "mycontainer";
    blobPath = "reports/" & createUUID() & ".txt";
    cloudPath = "azure://" & container & "/" & blobPath;
    fileWrite(cloudPath, "Azure blob content", "utf-8");
    data = fileRead(cloudPath, "utf-8");
    writeOutput("Read back: " & encodeForHTML(data));
</cfscript>
