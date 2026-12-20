<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Session set + logout (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
    // Set session values
    Session.userId = 123;
    Session.userName = "jdoe";

    // Logout: clear session (CF 10+)
    sessionInvalidate();
</cfscript>
