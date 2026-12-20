<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Parameterized queries with cfqueryparam and queryExecute (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- queryExecute with named params (struct) --->
<cfscript>
    qUser = queryExecute(
        "SELECT userId, userName, email FROM users WHERE userId = :id",
        { id: { value: URL.id, cfsqltype: "cf_sql_integer" } },
        { datasource: "mydsn" }
    );

    qOrders = queryExecute(
        "SELECT orderId, customerId, orderDate FROM orders WHERE status IN (:statusList)",
        { statusList: { value: Form.statusList, cfsqltype: "cf_sql_varchar", list: true } },
        { datasource: "mydsn" }
    );
</cfscript>
