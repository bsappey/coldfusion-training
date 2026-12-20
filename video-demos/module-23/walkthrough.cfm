
<cfscript>
// 1. Build the model once and keep it on the application scope.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";
alreadyCached = structKeyExists(application, "videoDemoChatModel") && !isNull(application.videoDemoChatModel);

demo = {
	title: "Performance and operations",
	kicker: "Module 23 · ColdFusion 2025",
	points: [
		"Reuse one ChatModel instead of creating it on every request.",
		"maxTokens caps the reply.",
		"try and catch turn a provider failure into a sentence the page can show."
	],
	rows: [],
	note: "Reload this page during the recording. The second load should say the model was reused."
};

// 2. Configure the chat model if it does not exist
if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	try {
		if (!alreadyCached) {
			application.videoDemoChatModel = ChatModel({
				provider: "openAi",
				apiKey: apiKey,
				modelName: "gpt-4o-mini",
				temperature: 0.2,
				maxTokens: 40
			});
		}
		// 3. The token cap is on the shared model. The catch is the operations path.
		response = application.videoDemoChatModel.chat("Explain ColdFusion scopes in one short sentence.");
		demo.rows = [
			{ label: "Shared model", value: alreadyCached ? "Reused the application-scoped model." : "Created the application-scoped model on this request." },
			{ label: "maxTokens", value: "40" }
		];
		demo.result = response.message;
	} catch (any providerError) {
		demo.result = "Unable to complete the AI call. " & providerError.message;
	}
}

include "../_page.cfm";
</cfscript>
