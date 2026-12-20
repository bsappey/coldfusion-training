<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Composition (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
component {
    public OrderService function init(required Logger logger) {
        variables.logger = arguments.logger;
        return this;
    }
    public struct function placeOrder(required struct order) {
        variables.logger.info("Placing order");
        return {};
    }
}
</cfscript>
