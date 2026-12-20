<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Simple CFC (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- components/Person.cfc --->
<cfcomponent>
    <cfproperty name="firstName" type="string">
    <cfproperty name="lastName" type="string">

    <cffunction name="init" returntype="Person" access="public">
        <cfargument name="firstName" type="string" required="true">
        <cfargument name="lastName" type="string" required="true">
        <cfset variables.firstName = arguments.firstName>
        <cfset variables.lastName = arguments.lastName>
        <cfreturn this>
    </cffunction>

    <cffunction name="getFullName" returntype="string" access="public">
        <cfreturn variables.firstName & " " & variables.lastName>
    </cffunction>
</cfcomponent>
