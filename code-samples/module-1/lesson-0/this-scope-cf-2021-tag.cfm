<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: This Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- This Scope Example --->
<cfcomponent>
    <cfset this.name = "UserService">
    <cfset this.version = "1.0">
    <cfset variables.privateData = "hidden">
    
    <cffunction name="getInfo" returntype="struct">
        <cfreturn {
            name: this.name,
            version: this.version
        }>
    </cffunction>
</cfcomponent>
