<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: GCS write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - GCS write and read (script) --->
<cfscript>
    bucket = "my-gcs-bucket";
    objectPath = "data/" & createUUID() & ".txt";
    cloudPath = "gcs://" & bucket & "/" & objectPath;
    fileWrite(cloudPath, "GCS content", "utf-8");
    data = fileRead(cloudPath, "utf-8");
    writeOutput("Read back: " & encodeForHTML(data));
</cfscript>
