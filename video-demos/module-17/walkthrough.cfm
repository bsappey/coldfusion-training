<!---
  Video 04 — Function tools
  Target: 3:00. ColdFusion 2025.
  Open TicketStatusTool.cfc first, then this file, then the browser.
--->
<cfscript>
// 1. TicketStatusTool.cfc in this folder exposes getTicketStatus as a remote method.
//    Ticket TKT-12345 returns "in progress". Any other id returns "open".
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";

demo = {
	title: "Function tools",
	kicker: "Module 17 · ColdFusion 2025",
	points: [
		"The tool is a CFC method with access remote.",
		"The agent config names the CFC, the method, and a description.",
		"The model chooses the tool. The method returns the status."
	],
	rows: [
		{ label: "Tool CFC", value: "TicketStatusTool" },
		{ label: "Method", value: "getTicketStatus" },
		{ label: "Ticket", value: "TKT-12345" }
	],
	note: "The working result should report that ticket TKT-12345 is in progress."
};

if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	chatModel = ChatModel({
		provider: "openAi",
		apiKey: apiKey,
		modelName: "gpt-4o-mini",
		temperature: 0.2,
		maxTokens: 40
	});
	// 2. Register one method. The description tells the model when to call it.
	agent = Agent({
		chatModel: chatModel,
		chatMemory: { type: "messageWindowChatMemory", maxMessages: 10, perUser: true },
		tools: [{
			cfc: "TicketStatusTool",
			methods: [{ method: "getTicketStatus", description: "Get the status of a support ticket by ID." }]
		}]
	});
	// 3. Ask for a ticket the tool knows. The browser shows the agent's answer.
	response = agent.chat("What is the status of ticket TKT-12345?", "user1");
	demo.result = response.message;
}

include "../_page.cfm";
</cfscript>
