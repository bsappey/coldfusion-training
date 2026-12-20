<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: sessionRotate() (CF 10+)
  Verify: Adobe ColdFusion User Guide: sessionRotate().
--->

<cfcontent type="text/html; charset=utf-8">

<!--- Example: establish session then rotate (e.g. after login) --->
<cfset Session.userId = 42>
<cfset Session.role = "user">
<cfset sessionRotate()>

<cfoutput>
    <p>Session rotated; user still in session: #encodeForHTML(Session.userId)#</p>
</cfoutput>
