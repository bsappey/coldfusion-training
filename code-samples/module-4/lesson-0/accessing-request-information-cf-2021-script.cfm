<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Accessing Request Information (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfcontent type="text/html; charset=utf-8">

<cfscript>
    // Same values in script (encode when embedding in HTML)
    writeOutput("<p>Request Method: " & encodeForHTML(CGI.REQUEST_METHOD) & "</p>");
    writeOutput("<p>Request URI: " & encodeForHTML(CGI.REQUEST_URI) & "</p>");
    writeOutput("<p>Query String: " & encodeForHTML(CGI.QUERY_STRING) & "</p>");
    writeOutput("<p>User Agent: " & encodeForHTML(CGI.HTTP_USER_AGENT) & "</p>");
    writeOutput("<p>Remote Address: " & encodeForHTML(CGI.REMOTE_ADDR) & "</p>");
</cfscript>
