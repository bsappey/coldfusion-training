<!---
  Auto-generated from modules-data.js (getModule18Data)
  codeTitle: Metadata filter (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
filter = { and: [
    { product: { eq: "coldfusion" } },
    { year: { gte: 2025 } }
] };
results = vs.search({ vector: [0.11, 0.22, 0.29], topK: 10, minScore: 0.0, filter: filter });
</cfscript>
