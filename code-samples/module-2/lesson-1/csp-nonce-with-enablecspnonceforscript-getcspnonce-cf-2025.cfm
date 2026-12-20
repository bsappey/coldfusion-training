<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: CSP nonce with enableCspNonceForScript + getCSPNonce() (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Application.cfc (CF 2025+) --->
<cfcomponent>
    <cfset this.name = "MyApplication">
    <cfset this.enableCspNonceForScript = true>
</cfcomponent>

<!--- Page with inline JS (CF 2025+) --->
<cfoutput>
<script type="text/javascript" #getCSPNonce(true)#>
    console.log("This inline script will be allowed by CSP when nonces match.");
</script>
</cfoutput>
