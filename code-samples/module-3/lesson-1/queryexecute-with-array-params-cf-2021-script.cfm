<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: queryExecute with array params (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
q = queryExecute(
    "SELECT * FROM products WHERE categoryId = ? AND active = ?",
    [ categoryId, true ],
    { datasource: "mydsn" }
);

// With types and null support:
q2 = queryExecute(
    "SELECT * FROM products WHERE categoryId = ? AND discontinued = ?",
    [
        { value: categoryId, cfsqltype: "cf_sql_integer" },
        { value: javacast("null", ""), cfsqltype: "cf_sql_bit", null: true }
    ],
    { datasource: "mydsn" }
);
</cfscript>
