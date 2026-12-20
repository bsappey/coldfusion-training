<!---
  Auto-generated from modules-data.js (getModule18Data)
  codeTitle: add and addAll (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
vs = GetVectorStoreClient({ dimension: 3, metricType: "COSINE" });
id1 = vs.add({ text: "Single insert.", vector: [0.10, 0.20, 0.30], metadata: { batch: "single" } });
ids = vs.addAll([
    { text: "Batch 1.", vector: [0.11, 0.21, 0.31], metadata: { batch: "multi" } },
    { text: "Batch 2.", vector: [0.12, 0.22, 0.32], metadata: { batch: "multi" } }
]);
</cfscript>
