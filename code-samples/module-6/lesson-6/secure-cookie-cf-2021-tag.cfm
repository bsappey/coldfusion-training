<!---
  Auto-generated from modules-data.js (getModule6Data)
  codeTitle: Secure cookie (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2021+ - Secure cookie --->
<cfcookie name="pref" value="#encodeForURL(value)#" secure="true" httpOnly="true" sameSite="Strict">
