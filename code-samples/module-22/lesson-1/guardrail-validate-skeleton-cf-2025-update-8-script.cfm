<!---
  codeTitle: Guardrail validate() skeleton (CF 2025 Update 8+)
  Verify: https://guides.adobe.com/coldfusion/en/docs/coldfusion-ai-guide/guardrails-for-ai-ethics-and-safety.html
  Note: Excerpt of a guardrail CFC. Save as a .cfc in production; this page shows the contract only.
--->
<cfscript>
// Minimal validate() contract (would live in PromptInjectionGuardrail.cfc)
componentBody = '
component {
    public struct function validate(required string message) {
        var result = { result: "success", message: "", repromptMessage: "" };
        if (findNoCase("ignore previous instructions", arguments.message)) {
            result.result = "failure";
            result.message = "Possible prompt injection detected.";
        }
        return result;
    }
}
';
writeOutput("<pre>" & encodeForHTML(componentBody) & "</pre>");
writeOutput("<p>Result codes: success, successWith, failure, fatal. Wire CFCs on Agent in lesson 4.</p>");
</cfscript>
