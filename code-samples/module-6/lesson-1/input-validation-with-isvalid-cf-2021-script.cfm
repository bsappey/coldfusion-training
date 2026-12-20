<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Input validation with isValid() (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Validate form/URL input (script) --->
<cfscript>
    id = trim(form.id);
    if (!isValid("integer", id) || id < 1)
        id = 0;

    email = trim(form.email);
    if (!isValid("email", email))
        email = "";

    status = trim(form.status);
    if (!listFindNoCase("active,pending,closed", status))
        status = "active";
</cfscript>
