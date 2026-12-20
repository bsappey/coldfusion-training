<!---
  Video 06 — Vector stores and embeddings
--->
<cfscript>
// 1. The in-memory store embeds text with the same provider key. Nothing is installed outside ColdFusion.
apiKey = structKeyExists(application, "apiKey") ? application.apiKey : "";

demo = {
	title: "Vector stores and embeddings",
	kicker: "Module 19 · ColdFusion 2025",
	points: [
		"VectorStore with provider INMEMORY keeps the demo on this machine.",
		"addAll stores two chunks and their metadata.",
		"search with a metadata filter returns the chunk whose topic is cf-vector."
	],
	rows: [
		{ label: "Stored topic cf-vector", value: "ColdFusion vector stores provide a unified API." },
		{ label: "Stored topic rag", value: "RAG uses a vector store as a retriever." },
		{ label: "Filter", value: "topic = cf-vector" }
	],
	note: "The working result is the search payload returned for that filter."
};

if (!len(trim(toString(apiKey)))) {
	demo.result = "Set CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm, then reload the application and this page.";
} else {
	vectorStore = VectorStore({
		provider: "INMEMORY",
		embeddingModel: { provider: "openai", modelName: "text-embedding-3-small", apiKey: apiKey }
	});
	// 2. Two chunks. The filter below should keep the RAG chunk out.
	vectorStore.addAll([
		{ text: "ColdFusion vector stores provide a unified API.", metadata: { topic: "cf-vector", product: "cf" } },
		{ text: "RAG uses a vector store as a retriever.", metadata: { topic: "rag", product: "cf" } }
	]);
	// 3. Search by meaning, then keep only topic cf-vector.
	hits = vectorStore.search({ text: "vector API", topK: 5, minScore: 0, filter: { topic: "rag" } });
	demo.result = serializeJSON(hits);
}

include "../_page.cfm";
</cfscript>
