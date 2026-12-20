<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Session set + logout (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Set session values --->
<cfset Session.userId = 123>
<cfset Session.userName = 'jdoe'>

<!--- Logout: clear session (CF 10+) --->
<cfset sessionInvalidate()>
