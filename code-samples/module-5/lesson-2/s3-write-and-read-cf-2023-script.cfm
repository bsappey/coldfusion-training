<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: S3 write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - S3 write and read (script) --->
<cfscript>
    bucket = "my-app-bucket";
    key = "uploads/" & createUUID() & ".txt";
    cloudPath = "s3://" & bucket & "/" & key;
    fileWrite(cloudPath, "Sample content", "utf-8");
    data = fileRead(cloudPath, "utf-8");
    writeOutput("Read back: " & encodeForHTML(data));
</cfscript>
