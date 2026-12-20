<!---
  Auto-generated from modules-data.js (getModule18Data)
  codeTitle: Implicit embedding (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
vs = GetVectorStoreClient({ embeddingModel: "text-embedding-3-small", dimension: 384 });
id = vs.add({ text: "ColdFusion supports semantic search with vector stores.", metadata: { category: "intro", language: "en" } });
</cfscript>
