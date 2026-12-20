<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Wiring dependencies (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Wiring --->
<cfset application.orderGateway = new gateways.OrderGateway(application.ds)>
<cfset application.orderService = new services.OrderService(application.orderGateway)>
