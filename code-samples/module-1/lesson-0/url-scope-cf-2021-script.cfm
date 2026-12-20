<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: URL Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// URL Scope Example
// URL: page.cfm?id=123&page=2&filter=active

// Validate and use URL parameters
param name="URL.id" type="numeric" default="0";
param name="URL.page" type="numeric" default="1";
param name="URL.filter" type="string" default="";

// Validate ranges
if (URL.page < 1) {
    URL.page = 1;
}

// Use in query (with parameterization)
qData = queryExecute(
    "SELECT * FROM products WHERE id = :id AND status = :filter LIMIT 10 OFFSET :offset",
    {
        id: { value: URL.id, cfsqltype: "cf_sql_integer" },
        filter: { value: URL.filter, cfsqltype: "cf_sql_varchar" },
        offset: { value: (URL.page - 1) * 10, cfsqltype: "cf_sql_integer" }
    },
    {datasource: "mydb"}
);
</cfscript>
