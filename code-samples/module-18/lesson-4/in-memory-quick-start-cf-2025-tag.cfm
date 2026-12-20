<!---
  Auto-generated from modules-data.js (getModule18Data)
  codeTitle: In-memory quick start (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
client = GetVectorStoreClient();
docs = [{ id: "1", text: "ColdFusion is a rapid application development platform.", vector: [0.1, 0.2, 0.9], metadata: { category: "tech" } }, { id: "2", text: "Python is popular for Data Science.", vector: [0.8, 0.1, 0.1], metadata: { category: "data" } }];
addedIds = client.addAll(docs);
results = client.search({ vector: [0.1, 0.2, 0.8], topK: 1 });
</cfscript>
