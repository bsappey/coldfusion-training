<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: GCS write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - GCS write and read --->
<cfset bucket = "my-gcs-bucket">
<cfset objectPath = "data/" & createUUID() & ".txt">
<cfset cloudPath = "gcs://" & bucket & "/" & objectPath>

<cffile action="write" file="#cloudPath#" output="GCS content" charset="utf-8">
<cffile action="read" file="#cloudPath#" variable="data">
<cfoutput>Read back: #encodeForHTML(data)#</cfoutput>
