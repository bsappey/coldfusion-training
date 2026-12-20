<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Param, trim, encode (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfcontent type="text/html; charset=utf-8">

<!--- Defaults + trim, then encode on output --->
<cfparam name="URL.q" type="string" default="">
<cfset q = Trim(URL.q)>
<cfoutput>
    <p>Search: #encodeForHTML(q)#</p>
</cfoutput>
