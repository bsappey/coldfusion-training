<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Default datasource (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- In Application.cfc: this.datasource = "mydsn"; --->

<cfquery name="qProducts" datasource="mydsn">
    SELECT productId, productName, unitPrice FROM products
</cfquery>
