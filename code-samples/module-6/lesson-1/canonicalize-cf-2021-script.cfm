<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: canonicalize() (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Canonicalize (script) --->
<cfscript>
    raw = form.searchText;
    try {
        clean = canonicalize(raw, true, true);
    } catch (any e) {
        clean = "";
    }
</cfscript>
