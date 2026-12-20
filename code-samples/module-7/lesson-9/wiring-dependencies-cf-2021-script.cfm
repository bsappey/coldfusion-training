<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Wiring dependencies (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
application.orderGateway = new gateways.OrderGateway(application.ds);
application.orderService = new services.OrderService(application.orderGateway);
</cfscript>
