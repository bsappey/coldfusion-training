<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Interface (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- IRepository.cfc --->
<cfcomponent interface="true">
    <cffunction name="getById" returntype="any" access="public">
        <cfargument name="id" type="numeric" required="true">
    </cffunction>
    <cffunction name="save" returntype="void" access="public">
        <cfargument name="entity" type="any" required="true">
    </cffunction>
</cfcomponent>
