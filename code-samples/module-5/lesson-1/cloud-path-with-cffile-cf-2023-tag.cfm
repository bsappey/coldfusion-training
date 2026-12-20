<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: Cloud path with cffile (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - Write and read via cloud path --->
<!--- Ensure cloud credentials/config are set in Administrator --->
<cffile action="write" file="s3://mybucket/path/file.txt" output="Hello Cloud!" charset="utf-8">
<cffile action="read" file="s3://mybucket/path/file.txt" variable="content">
<cfoutput>#encodeForHTML(content)#</cfoutput>
