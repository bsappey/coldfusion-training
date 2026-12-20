<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Composition (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Composition: service has a logger --->
<cfcomponent>
    <cffunction name="init" returntype="OrderService" access="public">
        <cfargument name="logger" type="Logger" required="true">
        <cfset variables.logger = arguments.logger>
        <cfreturn this>
    </cffunction>
    <cffunction name="placeOrder" returntype="struct" access="public">
        <cfargument name="order" type="struct" required="true">
        <cfset variables.logger.info("Placing order")>
        <!--- ... --->
    </cffunction>
</cfcomponent>
