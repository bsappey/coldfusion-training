<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: CSP nonce with enableCspNonceForScript + getCSPNonce() (CF 2025+)
  Verify: Adobe ColdFusion User Guide: getCSPNonce (CF 2025+).
--->

<cfcontent type="text/html; charset=utf-8">

<cfscript>
    // Page: inline script with nonce attribute from getCSPNonce(true)
    // Requires this.enableCspNonceForScript = true in Application.cfc (CF 2025+)
    try {
        nonceAttr = getCSPNonce(true);
        writeOutput("<script type=""text/javascript"" " & nonceAttr & ">");
        writeOutput("console.log(""nonce-protected inline script"");");
        writeOutput("</script>");
    } catch (any e) {
        writeOutput("<p><em>CSP nonce demo:</em> " & encodeForHTML(e.message) & "</p>");
    }
</cfscript>
