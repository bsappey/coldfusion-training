<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Password hashing (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Hash password (script) --->
<cfscript>
    salt = createUUID();
    hashedPassword = hash(form.password & salt, "SHA-256");
    // Store salt and hashedPassword in DB

    // On login:
    attemptHash = hash(form.password & storedSalt, "SHA-256");
    if (attemptHash == storedHashedPassword) {
        // login success, set session
        session.userId = userRecord.userId;
        session.authenticated = true;
    }
</cfscript>
