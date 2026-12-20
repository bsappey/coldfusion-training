<!---
  codeTitle: Agent retrievalAugmentor (CF 2025 Update 8+)
  retrievalAugmentor.contentRetriever uses vectorStore + maxResults + minScore
--->
<!--- CF 2025 Update 8+ - Agent + retrievalAugmentor --->
<cfscript>
chatModel = ChatModel({ provider: "openai", modelName: "gpt-4o-mini", apiKey: application.apiKey, temperature: 0.3 });
vectorStore = VectorStore({
    provider: "INMEMORY",
    embeddingModel: { provider: "openai", modelName: "text-embedding-3-small", apiKey: application.apiKey }
});
// Demo seed — production uses DocumentService.ingest (Module 20)
vectorStore.addAll([{ text: "Renewals open 30 days before the plan end date.", metadata: { topic: "renew" } }]);
aiAgent = Agent({
    chatModel: chatModel,
    chatMemory: { type: "messageWindowChatMemory", maxMessages: 10, perUser: true },
    retrievalAugmentor: {
        contentRetriever: {
            vectorStore: vectorStore,
            maxResults: 3,
            minScore: 0.2
        }
    }
});
response = aiAgent.chat("When can I renew?", "demo");
writeOutput(encodeForHTML(response.message));
</cfscript>
