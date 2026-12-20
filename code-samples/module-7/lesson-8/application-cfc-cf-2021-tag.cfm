<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Application.cfc (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Application.cfc (simplified) --->
<cfcomponent>
    <cffunction name="onApplicationStart" returntype="boolean" access="public">
        <cfset application.ds = "mydsn">
        <cfset application.userService = new services.UserService(application.ds)>
        <cfreturn true>
    </cffunction>
    <cffunction name="onRequestStart" returntype="boolean" access="public">
        <cfargument name="targetPage" type="string">
        <!--- auth, etc. --->
        <cfreturn true>
    </cffunction>
</cfcomponent>
