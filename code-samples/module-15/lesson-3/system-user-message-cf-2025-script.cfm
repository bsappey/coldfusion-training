<!---
  codeTitle: System + user message (CF 2025+)
--->
<cfscript>
chatModel = ChatModel({ provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.3 });
response = chatModel.chat("You are a helpful ColdFusion assistant. Be concise. In two sentences, when would you pick gpt-4o-mini over a larger model?");
writeOutput(encodeForHTML(response.message));
</cfscript>
