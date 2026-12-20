<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Constructor injection (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component {
    public OrderService function init(required OrderGateway orderGateway, UserService userService) {
        variables.orderGateway = arguments.orderGateway;
        variables.userService = arguments.userService;
        return this;
    }
    public query function getOrder(required numeric orderId) {
        return variables.orderGateway.getById(arguments.orderId);
    }
}
</cfscript>
