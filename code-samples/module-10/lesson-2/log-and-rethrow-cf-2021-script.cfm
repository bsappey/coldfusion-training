<!---
  Auto-generated from modules-data.js (getModule10Data)
  codeTitle: Log and rethrow (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
catch (any e) {
    log(type: "error", file: "myapp", text: e.message & " " & e.detail);
    rethrow;
}
</cfscript>
