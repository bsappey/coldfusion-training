<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Cookie Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// Cookie Scope Example
// Read existing cookie
if (StructKeyExists(Cookie, "userPref")) {
    userPreference = Cookie.userPref;
} else {
    userPreference = "default";
}

// Set new cookie
cfcookie name="userPref" value="dark" expires="30" httponly="yes" secure="no" samesite="Lax";

// Access cookie
writeOutput("<p>User Preference: " & Cookie.userPref & "</p>");
</cfscript>
