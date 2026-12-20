<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Application.cfc (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component {
    public boolean function onApplicationStart() {
        application.ds = "mydsn";
        application.userService = new services.UserService(application.ds);
        return true;
    }
    public boolean function onRequestStart(required string targetPage) {
        return true;
    }
}
</cfscript>
