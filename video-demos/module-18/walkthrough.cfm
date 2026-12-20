<!---
  Video 05 — Retrieval augmented generation
--->
<cfscript>
// 1. The chat model writes the answer. simpleRAG retrieves from the folder beside this file.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";
docsDir = expandPath("./docs/");

demo = {
	title: "Retrieval augmented generation",
	kicker: "Module 18 · ColdFusion 2025",
	points: [
		"Point simpleRAG at a folder of documents and a chat model.",
		"ingest reads that folder before the question.",
		"ask answers from the retrieved text. A plain chat call does not."
	],
	rows: [
		{ label: "Document folder", value: "video-demos/module-18/docs" },
		{ label: "Question", value: "When can I renew?" }
	],
	note: "The source file says renewals open 30 days before the plan end date."
};

if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	chatModel = ChatModel({
		provider: "openai",
		modelName: "gpt-4o-mini",
		apiKey: apiKey,
		temperature: 0.2,
		maxTokens: 60
	});
	// 2. minScore and maxResults limit which chunks are allowed into the answer.
	ragBot = simpleRAG(docsDir, chatModel, { minScore: 0.3, maxResults: 4 });
	ragBot.ingest();
	// 3. ask uses the ingested text. The browser shows answer.message.
	answer = ragBot.ask("Where can I find the renewal page?");
	demo.result = answer.message;
}

include "../_page.cfm";
</cfscript>
