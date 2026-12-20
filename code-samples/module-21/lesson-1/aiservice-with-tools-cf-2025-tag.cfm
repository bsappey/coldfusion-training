<!---
  Auto-generated from modules-data.js (getModule21Data)
  codeTitle: AIService with tools (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
aiServiceConfig = {
    CHATMODEL: chatModel,
    CHATMEMORY: { MAXMESSAGES: 20, PERUSER: true },
    TOOLS: [
        { CFC: "tool.SupportTool", METHODS: [
            { METHOD: "getTicketStatus", DESCRIPTION: "Get the status of a support ticket by ID. Use when user asks about ticket progress or state." },
            { METHOD: "createTicket", DESCRIPTION: "Create a new support ticket from user input. Use when user wants to report an issue or request support." }
        ]}
    ]
};
aiService = getAIService(aiServiceConfig);
response = aiService.chat("My ticket ID is TKT-12345. What is its status?", "user1");
</cfscript>
