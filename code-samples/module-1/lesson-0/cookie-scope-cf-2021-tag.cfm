<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Cookie Scope (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Cookie Scope Example --->
<!--- Read existing cookie --->
<cfif StructKeyExists(Cookie, "userPref")>
    <cfset userPreference = Cookie.userPref>
<cfelse>
    <cfset userPreference = "default">
</cfif>

<!--- Set new cookie --->
<cfcookie name="userPref" value="dark" expires="30" httponly="yes" secure="no" samesite="Lax">

<!--- Access cookie --->
<cfoutput>
    <p>User Preference: #Cookie.userPref#</p>
</cfoutput>
