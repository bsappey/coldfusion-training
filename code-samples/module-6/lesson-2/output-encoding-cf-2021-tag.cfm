<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Output encoding (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Safe output --->
<cfset userName = form.userName>
<cfset searchTerm = url.q>

<p>Hello, #encodeForHTML(userName)#.</p>
<input type="text" value="#encodeForHTMLAttribute(searchTerm)#" readonly>

<a href="search.cfm?q=#encodeForURL(searchTerm)#">Search again</a>
