<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: URL Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- URL Scope Example --->
<!--- URL: page.cfm?id=123&page=2&filter=active --->

<!--- Validate and use URL parameters --->
<cfparam name="URL.id" type="numeric" default="0">
<cfparam name="URL.page" type="numeric" default="1">
<cfparam name="URL.filter" type="string" default="">

<!--- Validate ranges --->
<cfif URL.page LT 1>
    <cfset URL.page = 1>
</cfif>

<!--- Use in query (with parameterization) --->
<cfquery name="qData" datasource="mydb">
    SELECT * FROM products
    WHERE id = <cfqueryparam value="#URL.id#" cfsqltype="cf_sql_integer">
    AND status = <cfqueryparam value="#URL.filter#" cfsqltype="cf_sql_varchar">
    LIMIT 10 OFFSET <cfqueryparam value="#(URL.page - 1) * 10#" cfsqltype="cf_sql_integer">
</cfquery>
