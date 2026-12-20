<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Param, trim, encode (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfcontent type="text/html; charset=utf-8">

<cfscript>
    param name="URL.q" type="string" default="";
    q = Trim(URL.q);
    writeOutput("<p>Search: " & encodeForHTML(q) & "</p>");
</cfscript>
