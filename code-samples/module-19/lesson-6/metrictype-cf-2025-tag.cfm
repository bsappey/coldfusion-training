<!---
  Auto-generated from modules-data.js (getModule19Data)
  codeTitle: metricType (CF 2025+)
  INMEMORY demo uses manual embeddings (no API key).
  Hosted providers accept metricType (e.g. COSINE) in their config struct.
--->
<!--- CF 2025+ - metricType for hosted stores; INMEMORY demo uses manual embeddings --->
<cfscript>
// Hosted stores (Milvus/Pinecone/etc.) take metricType in config, e.g. metricType: "COSINE".
vectorStoreClient = VectorStore({ provider: "INMEMORY" });
vectorStoreClient.addAll([
    { text: "ColdFusion vector stores provide a unified API.", embedding: [0.1, 0.2, 0.3], metadata: { topic: "cf-vector" } },
    { text: "RAG uses a vector store as a retriever.", embedding: [0.9, 0.1, 0.0], metadata: { topic: "rag" } }
]);
results = vectorStoreClient.search({ embedding: [0.15, 0.2, 0.25], topK: 2, minScore: 0 });
writeOutput("INMEMORY demo ready; hosted providers also accept metricType (e.g. COSINE). Hits: " & arrayLen(results));
</cfscript>
