<!---
  Auto-generated from modules-data.js (getModule19Data)
  codeTitle: Batch ingestion (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
vs = GetVectorStoreClient({ provider: "milvus", url: "...", apiKey: "...", dimension: 768, metricType: "COSINE", embeddingModel: "text-embedding-3-small" });
documentChunks = chunkDocument(largeDocument);
batchSize = 1000;
for (i = 1; i <= arrayLen(documentChunks); i += batchSize) {
    batchEnd = min(i + batchSize - 1, arrayLen(documentChunks));
    batch = arraySlice(documentChunks, i, batchEnd - i + 1);
    batchItems = [];
    for (chunk in batch) arrayAppend(batchItems, { text: chunk, metadata: { chunkIndex: i, totalChunks: arrayLen(documentChunks) } });
    vs.addAll(batchItems);
    sleep(100);
}
</cfscript>
