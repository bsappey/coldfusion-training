<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: Microservice Communication Patterns
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Service Client Component (CF 2021+) --->
<cfcomponent>
    <!--- Synchronous HTTP Communication --->
    <cffunction name="getUserFromUserService" returntype="struct">
        <cfargument name="userID" type="numeric" required="true">
        
        <cfhttp url="http://user-service:8080/api/users/#arguments.userID#" method="GET" result="httpResult">
            <cfhttpparam type="header" name="Content-Type" value="application/json">
            <cfhttpparam type="header" name="Authorization" value="Bearer #getAuthToken()#">
        </cfhttp>
        
        <cfif httpResult.statusCode EQ "200 OK">
            <cfreturn deserializeJSON(httpResult.fileContent)>
        <cfelse>
            <cfthrow message="User service error: #httpResult.statusCode#">
        </cfif>
    </cffunction>
    
    <!--- Async Communication with Message Queue (CF 2023+) --->
    <cffunction name="publishOrderEvent" returntype="void">
        <cfargument name="orderData" type="struct" required="true">
        
        <!--- Publish to message queue for async processing --->
        <cfset messageQueue = createObject("component", "MessageQueueService")>
        <cfset messageQueue.publish("order.created", serializeJSON(arguments.orderData))>
    </cffunction>
</cfcomponent>
