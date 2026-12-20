<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Default datasource (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
<!--- In Application.cfc: this.datasource = "mydsn"; --->

qProducts = queryExecute(
    "SELECT productId, productName, unitPrice FROM products",
    {},
    {}  // options; datasource optional when default set
);
</cfscript>
