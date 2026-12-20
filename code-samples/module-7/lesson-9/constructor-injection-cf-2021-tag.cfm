<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Constructor injection (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- OrderService depends on OrderGateway --->
<cfcomponent>
    <cffunction name="init" returntype="OrderService" access="public">
        <cfargument name="orderGateway" type="OrderGateway" required="true">
        <cfargument name="userService" type="UserService" required="false">
        <cfset variables.orderGateway = arguments.orderGateway>
        <cfset variables.userService = arguments.userService>
        <cfreturn this>
    </cffunction>
    <cffunction name="getOrder" returntype="query" access="public">
        <cfargument name="orderId" type="numeric" required="true">
        <cfreturn variables.orderGateway.getById(arguments.orderId)>
    </cffunction>
</cfcomponent>
