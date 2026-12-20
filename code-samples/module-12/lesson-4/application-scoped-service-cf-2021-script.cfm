<!---
  Auto-generated from modules-data.js (getModule12Data)
  codeTitle: Application-scoped service (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
application.contactService = new services.ContactService("mydsn");
qContacts = application.contactService.list();
</cfscript>
