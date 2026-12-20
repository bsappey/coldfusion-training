<!---
  Video 08 — Model Context Protocol
--->
<cfscript>
// 1. Production client shape. Use a public HTTPS host. Do not point this URL at localhost.
clientConfig = {
	transport: { type: "http", url: "https://mcp.example.com/mcp" },
	clientInfo: { name: "cf-training-client", version: "1.0.0" }
};

// 2. tools/list against the lesson endpoint on this same server.
mcpAppRoot = "";
mcpDemoPos = findNoCase("/video-demos/", cgi.script_name);
if (mcpDemoPos > 1) {
	mcpAppRoot = left(cgi.script_name, mcpDemoPos - 1);
}
endpointUrl = "http://127.0.0.1:" & cgi.server_port & mcpAppRoot & "/code-samples/module-21/lesson-1/mcp-endpoint.cfm";
cfhttp(method="POST", url=endpointUrl, result="listResult", timeout="20") {
	cfhttpparam(type="header", name="Content-Type", value="application/json");
	cfhttpparam(type="header", name="Accept", value="application/json, text/event-stream");
	cfhttpparam(type="body", value='{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}');
}

// 3. The browser shows the status and the tool list returned by that endpoint.
body = toString(listResult.fileContent);
demo = {
	title: "Model Context Protocol",
	kicker: "Module 21 · ColdFusion 2025",
	points: [
		"MCPClient is the production HTTP client. It expects a public host.",
		"This page lists tools through the local lesson endpoint instead.",
		"The working result is the tools list, including getTicketStatus."
	],
	rows: [
		{ label: "Production URL", value: clientConfig.transport.url },
		{ label: "Local endpoint", value: endpointUrl },
		{ label: "HTTP status", value: toString(listResult.statusCode) }
	],
	result: left(body, 900),
	note: "Start the training server before this recording. A connection error means the endpoint was not reachable."
};

include "../_page.cfm";
</cfscript>
