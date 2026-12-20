<!---
  Auto-generated from modules-data.js (getModule21Data)
  codeTitle: AIService with tools (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
aiServiceConfig = { CHATMODEL: chatModel, CHATMEMORY: { MAXMESSAGES: 20, PERUSER: true }, TOOLS: [{ CFC: "tool.SupportTool", METHODS: [{ METHOD: "getTicketStatus", DESCRIPTION: "Get status of a support ticket by ID." }, { METHOD: "createTicket", DESCRIPTION: "Create a new support ticket." }] }] };
aiService = getAIService(aiServiceConfig);
response = aiService.chat("What is the status of ticket TKT-12345?", "user1");
</cfscript>
