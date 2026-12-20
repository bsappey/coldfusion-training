<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: encodeForJavaScript (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Safe JS string (script) --->
<cfscript>
    configLabel = form.label;
    writeOutput('<script>var label = "' & encodeForJavaScript(configLabel) & '";</script>');
</cfscript>
