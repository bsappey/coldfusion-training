<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Property visibility (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component {
    property name="id" type="numeric";
    property name="name" type="string" access="public";
    property name="internalCache" type="struct" access="private";
    property name="packageHelper" type="string" access="package";
    public Config function init() {
        variables.internalCache = {};
        return this;
    }
}
</cfscript>
