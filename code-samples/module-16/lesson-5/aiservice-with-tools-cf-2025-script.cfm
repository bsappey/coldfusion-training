<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: AIService with tools (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
aiServiceConfig = { chatModel: chatModel, chatMemory: { maxMessages: 20, perUser: true }, tools: [{ cfc: "tool.SupportTool", methods: [{ method: "getTicketStatus", description: "Get the status of a support ticket by ID." }, { method: "createTicket", description: "Create a new support ticket." }] }] };
aiService = getAIService(aiServiceConfig);
response = aiService.chat("My ticket ID is TKT-12345. What is its status?", "user1");
</cfscript>
