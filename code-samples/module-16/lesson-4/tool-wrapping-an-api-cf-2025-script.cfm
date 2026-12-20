<!---
  Auto-generated from modules-data.js (getModule16Data)
  codeTitle: Tool wrapping an API (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
public struct function getOrderStatus(required string orderId) {
    result = callOrderAPI(arguments.orderId);
    return { status: result.status, tracking: result.tracking };
}
</cfscript>
