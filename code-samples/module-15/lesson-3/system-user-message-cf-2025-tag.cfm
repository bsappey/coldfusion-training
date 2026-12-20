<!---
  codeTitle: System + user message (CF 2025+)
--->
<cfset chatModel = ChatModel({ provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.3 })>
<cfset response = chatModel.chat("You are a helpful ColdFusion assistant. Be concise. In two sentences, when would you pick gpt-4o-mini over a larger model?")>
<cfoutput>#encodeForHTML(response.message)#</cfoutput>
