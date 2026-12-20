<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: CSRF token (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - CSRF token in form --->
<cfset session.csrfToken = createUUID()>
<form method="post" action="update.cfm">
    <input type="hidden" name="csrfToken" value="#encodeForHTMLAttribute(session.csrfToken)#">
    <!--- other fields --->
    <button type="submit">Submit</button>
</form>

<!--- In update.cfm: --->
<cfif NOT structKeyExists(form, "csrfToken") OR form.csrfToken NEQ session.csrfToken>
    <cfabort showerror="Invalid request">
</cfif>
