<!---
  Auto-generated from modules-data.js (getModule18Data)
  codeTitle: GetVectorStoreClient (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfset localStore = GetVectorStoreClient()>
<cfset prodStore = GetVectorStoreClient({ provider: "milvus", url: "https://127.0.0.1:19530", apiKey: "YOUR_API_KEY", collectionName: "cf_prod", dimension: 384, metricType: "COSINE", indexType: "HNSW" })>
