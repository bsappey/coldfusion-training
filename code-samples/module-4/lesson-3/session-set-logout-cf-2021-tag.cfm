<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Session set + logout (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfapplication name="Module2SessionLogoutDemo" sessionManagement="true" sessionTimeout="#CreateTimeSpan(0,0,30,0)#">

<cfset Session.userId = 123>
<cfset Session.userName = "jdoe">
<cfoutput>
    <p>Session user: #EncodeForHTML(Session.userName)#</p>
</cfoutput>
<!--- Logout: sessionInvalidate(); - use on a dedicated logout request; omitted here so this demo returns HTTP 200. --->
