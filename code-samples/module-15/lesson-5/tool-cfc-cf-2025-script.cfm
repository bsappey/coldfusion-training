<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: Tool CFC (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component {
    public string function getTicketStatus(required string ticketId) { return "in progress"; }
    public struct function createTicket(required string summary, required string priority) { return { id: createUUID(), status: "new" }; }
}
</cfscript>
