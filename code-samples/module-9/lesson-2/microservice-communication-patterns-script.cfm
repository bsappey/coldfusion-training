<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: Microservice Communication Patterns
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// Service Client Component (CF 2021+)
component {
    
    // Synchronous HTTP Communication
    function getUserFromUserService(required numeric userID) {
        var httpService = new http();
        httpService.setMethod("GET");
        httpService.setUrl("http://user-service:8080/api/users/" & arguments.userID);
        httpService.addParam(type="header", name="Content-Type", value="application/json");
        httpService.addParam(type="header", name="Authorization", value="Bearer " & getAuthToken());
        
        var result = httpService.send().getPrefix();
        
        if (result.statusCode == "200 OK") {
            return deserializeJSON(result.fileContent);
        } else {
            throw("User service error: " & result.statusCode);
        }
    }
    
    // Async Communication with Message Queue (CF 2023+)
    function publishOrderEvent(required struct orderData) {
        var messageQueue = new MessageQueueService();
        messageQueue.publish("order.created", serializeJSON(arguments.orderData));
    }
}
</cfscript>
