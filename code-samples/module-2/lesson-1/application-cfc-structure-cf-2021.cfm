<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Application.cfc Structure (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfcomponent>
    <!--- Application Settings --->
    <cfset this.name = "MyApplication">
    <cfset this.applicationTimeout = CreateTimeSpan(0, 2, 0, 0)>
    <cfset this.sessionManagement = true>
    <cfset this.sessionTimeout = CreateTimeSpan(0, 0, 30, 0)>
    
    <!--- Application Start --->
    <cffunction name="onApplicationStart" returntype="boolean">
        <cfset Application.initialized = true>
        <cfset Application.startTime = Now()>
        <cfreturn true>
    </cffunction>
    
    <!--- Request Start --->
    <cffunction name="onRequestStart" returntype="boolean">
        <cfargument name="targetPage" type="string" required="true">
        <!--- Pre-request logic here --->
        <cfreturn true>
    </cffunction>
    
    <!--- Request End --->
    <cffunction name="onRequestEnd" returntype="void">
        <cfargument name="targetPage" type="string" required="true">
        <!--- Post-request logic here --->
    </cffunction>
</cfcomponent>
