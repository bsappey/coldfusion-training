<!---
  Auto-generated from modules-data.js (getModule12Data)
  codeTitle: Application-scoped service (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- In Application.cfc onApplicationStart --->
<cfset application.contactService = new services.ContactService("mydsn")>

<!--- In index.cfm --->
<cfset qContacts = application.contactService.list()>
