<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Application Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// Application Scope Example
// In Application.cfc onApplicationStart()
function onApplicationStart() {
    Application.appName = "My Application";
    Application.startTime = Now();
    Application.counter = 0;
    Application.config = {
        maxUsers: 1000,
        maintenanceMode: false
    };
    return true;
}

// Access application data (read-only is safe)
writeOutput("<p>App: " & Application.appName & "</p>");
writeOutput("<p>Started: " & DateFormat(Application.startTime, "full") & "</p>");

// Modify with lock (thread-safe)
lock scope="Application" timeout="10" type="exclusive" {
    Application.counter++;
}
</cfscript>
