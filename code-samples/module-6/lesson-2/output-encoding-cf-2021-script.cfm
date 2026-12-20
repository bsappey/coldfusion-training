<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Output encoding (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Safe output (script) --->
<cfscript>
    userName = form.userName;
    searchTerm = url.q;
</cfscript>
<p>Hello, #encodeForHTML(userName)#.</p>
<input type="text" value="#encodeForHTMLAttribute(searchTerm)#" readonly>

<cfoutput><a href="search.cfm?q=#encodeForURL(searchTerm)#">Search again</a></cfoutput>
