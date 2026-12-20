<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Query of Queries (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
qFiltered = queryExecute(
    "SELECT productName, unitPrice FROM qProducts WHERE unitPrice > 10 ORDER BY unitPrice DESC",
    {},
    { dbtype: "query" }
);
</cfscript>
