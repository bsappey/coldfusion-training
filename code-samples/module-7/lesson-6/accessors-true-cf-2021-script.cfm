<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: accessors="true" (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component accessors="true" {
    property name="firstName" type="string";
    property name="lastName" type="string";
    property name="createdAt" type="date" getter="true" setter="false";
    public User function init() {
        setFirstName("");
        setLastName("");
        variables.createdAt = now();
        return this;
    }
}
</cfscript>
