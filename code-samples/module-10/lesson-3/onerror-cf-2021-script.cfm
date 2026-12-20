<!---
  Auto-generated from modules-data.js (getModule10Data)
  codeTitle: onError (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
public void function onError(required any exception, required string eventName) {
    log(type: "error", file: "app_errors", text: arguments.exception.message);
    include "error.cfm";
}
</cfscript>
