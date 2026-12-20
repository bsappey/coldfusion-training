<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: CSRF token (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - CSRF check (script) --->
<cfscript>
    if (!structKeyExists(form, "csrfToken") || form.csrfToken != session.csrfToken) {
        abort showerror="Invalid request";
    }
    // Regenerate token after use
    session.csrfToken = createUUID();
</cfscript>
