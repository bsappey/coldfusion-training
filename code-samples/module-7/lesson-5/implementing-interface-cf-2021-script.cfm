<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Implementing interface (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component implements="IRepository" {
    public any function getById(required numeric id) {
        return queryNew("");
    }
    public void function save(required any entity) { }
}
</cfscript>
