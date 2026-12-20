<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: Azure Blob write and read (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - Azure Blob write and read --->
<cfset container = "mycontainer">
<cfset blobPath = "reports/" & createUUID() & ".txt">
<cfset cloudPath = "azure://" & container & "/" & blobPath>

<cffile action="write" file="#cloudPath#" output="Azure blob content" charset="utf-8">
<cffile action="read" file="#cloudPath#" variable="data">
<cfoutput>Read back: #encodeForHTML(data)#</cfoutput>
