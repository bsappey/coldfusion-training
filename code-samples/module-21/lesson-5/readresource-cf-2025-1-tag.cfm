<!---
  Auto-generated from modules-data.js (getModule20Data)
  codeTitle: readResource (CF 2025.1+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025.1+ --->
<cfscript>
uri = "file:///logs/app.log";
if (client.isResourceReadable(uri)) {
    resData = client.readResource(uri);
    if (arrayLen(resData.contents) && structKeyExists(resData.contents[1], "text"))
        logText = resData.contents[1].text;
    writeOutput("<pre>" & encodeForHTML(logText) & "</pre>");
} else {
    writeOutput("Resource not readable: " & uri);
}
</cfscript>
