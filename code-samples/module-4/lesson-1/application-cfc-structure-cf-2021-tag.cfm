<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Application.cfc Structure (CF 2021+)
  Mirrors module UI; deploy as Application.cfc at app root for real use.
  Verified: Adobe ColdFusion User Guide - Application.cfc lifecycle methods.
--->

<cfcontent type="text/html; charset=utf-8">

<cfset tagExample = '<cfcomponent>
    <!--- Application Settings --->
    <cfset this.name = "MyApplication">
    <cfset this.applicationTimeout = CreateTimeSpan(0, 2, 0, 0)>
    <cfset this.sessionManagement = true>
    <cfset this.sessionTimeout = CreateTimeSpan(0, 0, 30, 0)>

    <!--- Runs once when the application scope is created --->
    <cffunction name="onApplicationStart" returntype="boolean">
        <cfset Application.initialized = true>
        <cfset Application.startTime = Now()>
        <cfreturn true>
    </cffunction>

    <!--- First hit of a new session (sessionManagement must be true) --->
    <cffunction name="onSessionStart" returntype="void">
        <!--- e.g. Session.cart = [] --->
    </cffunction>

    <cffunction name="onRequestStart" returntype="boolean">
        <cfargument name="targetPage" type="string" required="true">
        <cfreturn true>
    </cffunction>

    <cffunction name="onRequestEnd" returntype="void">
        <cfargument name="targetPage" type="string" required="true">
    </cffunction>

    <!--- Session ending: timeout, invalidate, etc. --->
    <cffunction name="onSessionEnd" returntype="void">
    </cffunction>

    <!--- Application scope ending: timeout, restart, shutdown --->
    <cffunction name="onApplicationEnd" returntype="void">
    </cffunction>

    <!--- Uncaught exception in this application --->
    <cffunction name="onError" returntype="void">
        <cfargument name="exception" type="any" required="true">
        <cfargument name="eventName" type="string" required="true">
        <!--- cflog / WriteLog / cfinclude error page --->
    </cffunction>

    <!--- Requested template not found; return true if you fully handled the response --->
    <cffunction name="onMissingTemplate" returntype="boolean">
        <cfargument name="targetPage" type="string" required="true">
        <cfreturn false>
    </cffunction>
</cfcomponent>'>

<cfoutput>
    <h2>Application.cfc (tag-style outline)</h2>
    <pre>#encodeForHTML(tagExample)#</pre>
    <p><strong>Note:</strong> Save as <code>Application.cfc</code> at the application root, not as a demo .cfm. Event methods are optional; ColdFusion invokes them automatically.</p>
</cfoutput>
