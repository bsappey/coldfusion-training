<!---
  codeTitle: .chat() with struct (CF 2025+)
--->
<cfset chatModel = ChatModel({ provider: "openAi", apiKey: application.apiKey, modelName: "gpt-4o-mini", temperature: 0.2 })>
<cfset response = chatModel.chat("You are a code converter. Reply with code only. Convert writeOutput(x) from CFML to a one-line JavaScript console.log.")>
<cfoutput>#encodeForHTML(response.message)#</cfoutput>
