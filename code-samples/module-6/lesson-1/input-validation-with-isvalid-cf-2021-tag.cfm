<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Input validation with isValid() (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Validate form/URL input --->
<cfset id = trim(form.id)>
<cfif NOT isValid("integer", id) OR id LT 1>
    <cfset id = 0>
</cfif>

<cfset email = trim(form.email)>
<cfif NOT isValid("email", email)>
    <cfset email = "">
</cfif>

<cfset status = trim(form.status)>
<cfif NOT listFindNoCase("active,pending,closed", status)>
    <cfset status = "active">
</cfif>
