<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: CSP nonce with enableCspNonceForScript + getCSPNonce() (CF 2025+)
  Verify: Adobe ColdFusion User Guide: getCSPNonce, enableCspNonceForScript (CF 2025+).
--->

<cfcontent type="text/html; charset=utf-8">

<!--- Application.cfc (CF 2025+) --->
<!--- In real apps: component lives in Application.cfc; shown here as reference only. --->
<cftry>
    <cfoutput>
        <script type="text/javascript" #getCSPNonce(true)#>
            console.log("This inline script will be allowed by CSP when nonces match.");
        </script>
    </cfoutput>
    <cfcatch type="any">
        <p><em>CSP nonce demo:</em> requires ColdFusion 2025+, <code>enableCspNonceForScript</code> in <code>Application.cfc</code>. (#encodeForHTML(cfcatch.message)#)</p>
    </cfcatch>
</cftry>
