<!---
  Video 02 — Chat models and prompting
  Target: 3:00. ColdFusion 2025.
  Record this file in VS Code, then load it in the browser.
--->
<cfscript>
// 1. Same provider and model. Temperature and maxTokens change on the config, not inside the prompt.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";

base = {
	provider: "openAi",
	apiKey: apiKey,
	modelName: "gpt-4o-mini"
};

// 2. A plain string is the user prompt.
plainConfig = duplicate(base);
plainConfig.temperature = 0.2;
plainConfig.maxTokens = 40;

// 3. Put the role in the same string. ChatModel does not take a separate system call in this sample.
guidedConfig = duplicate(base);
guidedConfig.temperature = 0.2;
guidedConfig.maxTokens = 60;

// 4. A lower temperature and a token cap keep the third answer short.
tightConfig = duplicate(base);
tightConfig.temperature = 0.2;
tightConfig.maxTokens = 24;

demo = {
	title: "Chat models and prompting",
	kicker: "Module 15 · ColdFusion 2025",
	points: [
		"ChatModel is created from a config struct.",
		"The chat method takes the prompt as a string.",
		"Temperature and maxTokens are set before the call."
	],
	rows: [],
	note: "Three live calls. The working result is the short, token-capped answer."
};

if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	plain = ChatModel(plainConfig).chat("What is a ColdFusion variable? One sentence.");
	guided = ChatModel(guidedConfig).chat("You are a ColdFusion instructor. In one sentence, name the scope you would use for a value that must last for the whole application.");
	tight = ChatModel(tightConfig).chat("Name three ColdFusion scopes, separated by commas.");
	demo.rows = [
		{ label: "Plain prompt", value: plain.message },
		{ label: "Role in the prompt", value: guided.message },
		{ label: "maxTokens 24", value: tight.message }
	];
	demo.result = tight.message;
}

include "../_page.cfm";
</cfscript>
