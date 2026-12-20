<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: cfqueryparam (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Safe query (tag) --->
<cfquery name="qUser" datasource="mydsn">
    SELECT userId, userName, email
    FROM users
    WHERE userId = <cfqueryparam value="#url.id#" cfsqltype="cf_sql_integer">
      AND status = <cfqueryparam value="#form.status#" cfsqltype="cf_sql_varchar">
</cfquery>
