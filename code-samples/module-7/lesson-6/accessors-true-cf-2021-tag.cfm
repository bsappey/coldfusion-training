<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: accessors="true" (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- accessors="true" --->
<cfcomponent accessors="true">
    <cfproperty name="firstName" type="string">
    <cfproperty name="lastName" type="string">
    <cfproperty name="createdAt" type="date" getter="true" setter="false">

    <cffunction name="init" returntype="User" access="public">
        <cfset setFirstName("")>
        <cfset setLastName("")>
        <cfset variables.createdAt = now()>
        <cfreturn this>
    </cffunction>
</cfcomponent>
