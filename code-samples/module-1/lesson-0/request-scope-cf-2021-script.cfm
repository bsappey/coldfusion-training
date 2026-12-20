<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Request Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// Request Scope Example
// Set in main page
Request.requestId = CreateUUID();
Request.startTime = Now();
Request.userContext = {userId: 123, role: "admin"};

// Access in included file or custom tag
include "includes/header.cfm";

// In header.cfm, you can access:
// Request.requestId
// Request.startTime
// Request.userContext.userId
</cfscript>
