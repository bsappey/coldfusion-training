<!---
  Auto-generated from modules-data.js (getModule17Data)
  codeTitle: Client with embedding model (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
client = GetVectorStoreClient({
    provider: "milvus",
    collectionName: "cf_embed_demo",
    dimension: 384,
    embeddingModel: "text-embedding-3-small"
});
ids = client.addAll([
    { text: "ColdFusion integrates with vector stores.", metadata: { section: "overview" } },
    { text: "Vector stores power semantic search and RAG.", metadata: { section: "concepts" } }
]);
</cfscript>
