<!---
  Auto-generated from modules-data.js (getModule16Data)
  codeTitle: TOOLS registration (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
aiServiceConfig = { chatModel: chatModel, tools: [{ cfc: "tool.SupportTool", methods: [{ method: "getTicketStatus", description: "Get ticket status by ID. Use when user asks about ticket progress." }, { method: "createTicket", description: "Create a ticket. Use when user wants to report an issue." }] }] };
</cfscript>
