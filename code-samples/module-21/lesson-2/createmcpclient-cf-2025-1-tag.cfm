<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: createMCPClient (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025.1+ --->
<cfscript>
configData = {
    transport: { type: "http", url: "http://127.0.0.1:8500/mcp/server.cfm" },
    clientInfo: { name: "my-coldfusion-client", version: "1.0.0" },
    capabilities: { sampling: true, roots: true, elicitation: true },
    initializationTimeout: 10,
    requestTimeout: 30
};
mcpClients = createMCPClient(configData);
client = mcpClients[1];
</cfscript>
