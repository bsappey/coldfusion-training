<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: S3 write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - S3 write and read --->
<cfset bucket = "my-app-bucket">
<cfset key = "uploads/" & createUUID() & ".txt">
<cfset cloudPath = "s3://" & bucket & "/" & key>

<cffile action="write" file="#cloudPath#" output="Sample content" charset="utf-8">
<cffile action="read" file="#cloudPath#" variable="data">
<cfoutput>Read back: #encodeForHTML(data)#</cfoutput>
