<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Parameterized queries with cfqueryparam and queryExecute (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Single value --->
<cfquery name="qUser" datasource="mydsn">
    SELECT userId, userName, email
    FROM users
    WHERE userId = <cfqueryparam value="#URL.id#" cfsqltype="cf_sql_integer">
</cfquery>

<!--- IN clause with list --->
<cfquery name="qOrders" datasource="mydsn">
    SELECT orderId, customerId, orderDate
    FROM orders
    WHERE status IN (<cfqueryparam value="#Form.statusList#" cfsqltype="cf_sql_varchar" list="true">)
</cfquery>
