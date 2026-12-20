<!---
  Video 03 — Agents and conversational memory
  Target: 3:00. ColdFusion 2025.
  Record this file in VS Code, then load it in the browser.
--->
<cfscript>
// 1. The agent borrows a chat model. Memory is a separate setting.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";
chatModel = "";
agent = "";

demo = {
	title: "Agents and conversational memory",
	kicker: "Module 16 · ColdFusion 2025",
	points: [
		"Build the chat model first.",
		"Pass message-window memory and a user id into the agent.",
		"systemMessage sets the persona. The second chat call should remember the first."
	],
	rows: [],
	note: "Both turns use the user id demoUser. A new id would start a new window."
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
	// 2. Keep a short window and separate it per user.
	agent = Agent({
		chatModel: chatModel,
		chatMemory: { type: "messageWindowChatMemory", maxMessages: 10, perUser: true }
	});
	// 3. Persona, then two turns on the same user id.
	agent.systemMessage("You are a ColdFusion instructor. Be concise.");
	firstTurn = agent.chat("My favorite scope is the application scope.", "demoUser");
	secondTurn = agent.chat("Which scope did I just say was my favorite?", "demoUser");
	demo.rows = [
		{ label: "First turn", value: firstTurn.message },
		{ label: "Second turn", value: secondTurn.message }
	];
	demo.result = secondTurn.message;
}

include "../_page.cfm";
</cfscript>
