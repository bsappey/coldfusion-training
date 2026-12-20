<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Application Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Application Scope Example --->
<!--- In Application.cfc onApplicationStart() --->
<cffunction name="onApplicationStart" returntype="boolean">
    <cfset Application.appName = "My Application">
    <cfset Application.startTime = Now()>
    <cfset Application.counter = 0>
    <cfset Application.config = {
        maxUsers: 1000,
        maintenanceMode: false
    }>
    <cfreturn true>
</cffunction>

<!--- Access application data (read-only is safe) --->
<cfoutput>
    <p>App: #Application.appName#</p>
    <p>Started: #DateFormat(Application.startTime, "full")#</p>
</cfoutput>

<!--- Modify with lock (thread-safe) --->
<cflock scope="Application" timeout="10" type="exclusive">
    <cfset Application.counter++>
</cflock>
