<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: STDIO transport (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025.1+ --->
<cfscript>
configData = {
    transport: { type: "stdio", command: "/usr/local/bin/node", args: ["/Users/user/mcp-servers/server.js"], env: { apiKey: "sk-aaa", NODE_ENV: "production" } },
    clientInfo: { name: "stdio-client", version: "1.0.0" },
    requestTimeout: 60
};
mcpClients = createMCPClient(configData);
</cfscript>
