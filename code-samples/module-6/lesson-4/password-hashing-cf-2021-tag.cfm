<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Password hashing (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Hash password with salt --->
<cfset salt = createUUID()>
<cfset hashedPassword = hash(form.password & salt, "SHA-256")>
<!--- Store salt and hashedPassword in DB --->

<!--- On login: --->
<cfset storedSalt = ""><!--- from DB --->
<cfset attemptHash = hash(form.password & storedSalt, "SHA-256")>
<cfif attemptHash EQ storedHashedPassword>
    <!--- login success --->
</cfif>
