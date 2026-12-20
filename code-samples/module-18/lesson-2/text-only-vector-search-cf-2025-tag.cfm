<!---
  Auto-generated from modules-data.js (getModule17Data)
  codeTitle: Text-only vector search (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ - Minimal RAG-style search --->
<cfscript>
client = GetVectorStoreClient({ dimension: 384, embeddingModel: "text-embedding-3-small" });
client.addAll([
    { text: "ColdFusion vector stores provide a unified API over multiple providers.", metadata: { topic: "cf-vector" } },
    { text: "Retrieval-Augmented Generation uses a vector store as a retriever.", metadata: { topic: "rag" } }
]);
results = client.search({ text: "How does ColdFusion support RAG?" });
// Use results to build context for ChatModel.chat()
</cfscript>
