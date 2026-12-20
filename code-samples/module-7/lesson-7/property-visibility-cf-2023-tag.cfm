<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Property visibility (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ --->
<cfcomponent>
    <cfproperty name="id" type="numeric">
    <cfproperty name="name" type="string" access="public">
    <cfproperty name="internalCache" type="struct" access="private">
    <cfproperty name="packageHelper" type="string" access="package">

    <cffunction name="init" returntype="Config" access="public">
        <cfset variables.internalCache = {}>
        <cfreturn this>
    </cffunction>
</cfcomponent>
