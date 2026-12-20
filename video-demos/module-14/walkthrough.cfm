<!---
  Video 01 — Introduction to AI in ColdFusion
  Target: 3:00. ColdFusion 2025.
  Record this file in VS Code, then load it in the browser.
--->
<cfscript>
// 1. The key stays in the environment or in config/local-ai-secrets.cfm.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";

// 2. One struct selects the provider and the model. Application code does not change when the struct changes.
chatConfig = {
	provider: "openAi",
	apiKey: apiKey,
	modelName: "gpt-4o-mini",
	temperature: 0.3
};

// 3. ChatModel is a single prompt. Agent adds memory and tools. RAG adds your documents.
demo = {
	title: "Introduction to AI in ColdFusion",
	kicker: "Module 14 · ColdFusion 2025",
	points: [
		"The config struct selects the provider and the model.",
		"ChatModel answers one prompt.",
		"Use Agent when you need memory or tools, and RAG when the answer must come from your files."
	],
	rows: [
		{ label: "Provider", value: chatConfig.provider },
		{ label: "Model", value: chatConfig.modelName }
	],
	note: "Reload after the API key is set. The answer below is the live model response."
};

// 4. One call. The browser shows response.message.
if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	chatModel = ChatModel(chatConfig);
	response = chatModel.chat("In one sentence, what does ColdFusion's ChatModel do?");
	demo.result = response.message;
}

include "../_page.cfm";
</cfscript>
