<!---
  Auto-generated from modules-data.js (getModule15Data)
  codeTitle: AIService with tools (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset aiServiceConfig = {
    chatModel: chatModel,
    chatMemory: { maxMessages: 20, perUser: true },
    tools: [
        { cfc: "tool.SupportTool", methods: [
            { method: "getTicketStatus", description: "Get the status of a support ticket by ID. Use when the user asks about ticket status." },
            { method: "createTicket", description: "Create a new support ticket. Use when the user wants to report an issue." }
        ] }
    ]
}>
<cfset aiService = getAIService(aiServiceConfig)>
<cfset response = aiService.chat("My ticket ID is TKT-12345. What is its status?", "user1")>
