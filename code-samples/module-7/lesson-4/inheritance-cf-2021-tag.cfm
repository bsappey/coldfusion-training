<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Inheritance (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Animal.cfc (base) --->
<cfcomponent>
    <cffunction name="speak" returntype="string" access="public">
        <cfreturn "Some sound">
    </cffunction>
</cfcomponent>

<!--- Dog.cfc (child) --->
<cfcomponent extends="Animal">
    <cffunction name="speak" returntype="string" access="public">
        <cfreturn "Woof">
    </cffunction>
</cfcomponent>
