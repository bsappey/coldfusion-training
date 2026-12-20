<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Request Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Request Scope Example --->
<!--- Set in main page --->
<cfset Request.requestId = CreateUUID()>
<cfset Request.startTime = Now()>
<cfset Request.userContext = {userId: 123, role: "admin"}>

<!--- Access in included file or custom tag --->
<cfinclude template="includes/header.cfm">

<!--- In header.cfm, you can access: --->
<!--- #Request.requestId# --->
<!--- #Request.startTime# --->
<!--- #Request.userContext.userId# --->
