<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: sessionRotate() (CF 10+)
  Verify: Adobe ColdFusion User Guide: sessionRotate().
--->

<cfcontent type="text/html; charset=utf-8">

<cfscript>
    // After successful authentication, store identity then rotate:
    Session.userId = 42;
    Session.role = "user";
    sessionRotate();

    writeOutput("<p>Session rotated; user still in session: " & encodeForHTML(toString(Session.userId)) & "</p>");
</cfscript>
