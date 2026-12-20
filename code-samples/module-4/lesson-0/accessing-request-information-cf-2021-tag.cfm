<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Accessing Request Information (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfcontent type="text/html; charset=utf-8">

<!--- Accessing request / CGI data (tag) --->
<cfoutput>
    <p>Request Method: #encodeForHTML(CGI.REQUEST_METHOD)#</p>
    <p>Request URI: #encodeForHTML(CGI.REQUEST_URI)#</p>
    <p>Query String: #encodeForHTML(CGI.QUERY_STRING)#</p>
    <p>User Agent: #encodeForHTML(CGI.HTTP_USER_AGENT)#</p>
    <p>Remote Address: #encodeForHTML(CGI.REMOTE_ADDR)#</p>
</cfoutput>
