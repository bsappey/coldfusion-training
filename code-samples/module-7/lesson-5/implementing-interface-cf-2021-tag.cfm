<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Implementing interface (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- UserRepository.cfc --->
<cfcomponent implements="IRepository">
    <cffunction name="getById" returntype="any" access="public">
        <cfargument name="id" type="numeric" required="true">
        <!--- implementation --->
        <cfreturn queryNew("")>
    </cffunction>
    <cffunction name="save" returntype="void" access="public">
        <cfargument name="entity" type="any" required="true">
        <!--- implementation --->
    </cffunction>
</cfcomponent>
