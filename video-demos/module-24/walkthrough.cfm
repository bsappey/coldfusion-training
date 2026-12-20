<!---
--->
<cfscript>
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";
task = "draft";
chosenModel = (task == "draft" || task == "classify") ? "gpt-4o-mini" : "gpt-4o";
otherTask = "draft";
otherModel = (otherTask == "summarize" || otherTask == "classify") ? "gpt-4o-mini" : "gpt-4o";

demo = {
	title: "Enterprise AI patterns",
	kicker: "Module 24 · ColdFusion 2025",
	points: [
		"Route on the task before you create the chat model.",
		"Summarize and classify use gpt-4o-mini. A draft uses gpt-4o.",
		"Only the selected model is called."
	],
	rows: [
		{ label: "This task", value: task },
		{ label: "Chosen model", value: chosenModel },
		{ label: "Draft would use", value: otherModel }
	],
	note: "The second branch is visible in the code and in the table. This request does not call it."
};

if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	chatModel = ChatModel({
		provider: "openAi",
		apiKey: apiKey,
		modelName: chosenModel,
		temperature: 0.2,
		maxTokens: 30
	});
	response = chatModel.chat("Summarize in five words: ColdFusion ships native RAG and agents.");
	demo.result = chosenModel & ": " & response.message;
}

include "../_page.cfm";
</cfscript>
