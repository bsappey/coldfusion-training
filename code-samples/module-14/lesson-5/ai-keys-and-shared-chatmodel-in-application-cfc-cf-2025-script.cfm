<!---
  codeTitle: AI keys and shared ChatModel in Application.cfc (CF 2025+)
  Pattern only — do not replace this training app's Application.cfc from the Run link.
--->
<cfscript>
// Illustrative onApplicationStart body (excerpt)
demo = { apiKey: "" };
rawEnv = createObject("java", "java.lang.System").getenv("CF_TRAINING_OPENAI_API_KEY");
if (!isNull(rawEnv) && len(trim(toString(rawEnv)))) {
    demo.apiKey = toString(rawEnv);
} else if (structKeyExists(application, "apiKey") && len(trim(toString(application.apiKey)))) {
    demo.apiKey = application.apiKey; // show whatever this training app already loaded
}
demo.aiConfig = {
    provider: "openAi",
    apiKey: demo.apiKey,
    modelName: "gpt-4o-mini",
    temperature: 0.3
};
writeOutput("<p>aiConfig.provider: " & encodeForHTML(demo.aiConfig.provider) & "</p>");
writeOutput("<p>apiKey present: " & (len(trim(toString(demo.apiKey))) ? "yes" : "no") & "</p>");
if (len(trim(toString(demo.apiKey)))) {
    shared = ChatModel(demo.aiConfig);
    response = shared.chat("Reply with one word: ready");
    writeOutput("<p>" & encodeForHTML(response.message) & "</p>");
} else {
    writeOutput("<p>Set CF_TRAINING_OPENAI_API_KEY or local-ai-secrets (see SETUP.md), then reload the application.</p>");
}
</cfscript>
