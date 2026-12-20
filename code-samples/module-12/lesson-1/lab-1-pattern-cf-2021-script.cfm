<!---
  Auto-generated from modules-data.js (getModule12Data)
  codeTitle: Lab 1 pattern (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
errors = [];
if (structKeyExists(form, "submit")) {
    if (!len(trim(form.name))) arrayAppend(errors, "Name is required");
    if (!isValid("email", form.email)) arrayAppend(errors, "Valid email is required");
    if (arrayLen(errors) == 0) { /* show success */ }
}
if (arrayLen(errors) > 0 || !structKeyExists(form, "submit")) { /* show form */ }
</cfscript>
