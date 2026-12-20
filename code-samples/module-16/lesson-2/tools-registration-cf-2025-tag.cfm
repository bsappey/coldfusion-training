<!---
  Auto-generated from modules-data.js (getModule16Data)
  codeTitle: TOOLS registration (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset aiServiceConfig = {
    chatModel: chatModel,
    tools: [
        { cfc: "tool.SupportTool", methods: [
            { method: "getTicketStatus", description: "Get the status of a support ticket by ID. Use when the user asks about the progress or state of a ticket." },
            { method: "createTicket", description: "Create a new support ticket. Use when the user wants to report an issue or request support." }
        ] }
    ]
}>
