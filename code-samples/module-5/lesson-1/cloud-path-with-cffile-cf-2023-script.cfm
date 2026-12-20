<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: Cloud path with cffile (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - Write and read via cloud path (script) --->
<cfscript>
    fileWrite("s3://mybucket/path/file.txt", "Hello Cloud!", "utf-8");
    content = fileRead("s3://mybucket/path/file.txt", "utf-8");
    writeOutput(encodeForHTML(content));
</cfscript>
