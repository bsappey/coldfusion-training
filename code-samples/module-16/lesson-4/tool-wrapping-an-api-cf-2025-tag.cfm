<!---
  Auto-generated from modules-data.js (getModule16Data)
  codeTitle: Tool wrapping an API (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Tool that calls an API --->
<cffunction name="getOrderStatus" returntype="struct" access="public">
    <cfargument name="orderId" type="string" required="true">
    <!--- cfhttp or rest call to orders API --->
    <cfset result = callOrderAPI(arguments.orderId)>
    <cfreturn { status: result.status, tracking: result.tracking }>
</cffunction>
