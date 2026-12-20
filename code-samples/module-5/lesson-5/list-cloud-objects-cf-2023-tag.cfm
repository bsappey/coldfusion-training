<!---
  Auto-generated from modules-data.js (getModule5Data)
  codeTitle: List cloud objects (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2023+ - List objects in S3 prefix --->
<cfset listPath = "s3://my-app-bucket/uploads/">
<cfdirectory action="list" directory="#listPath#" name="qList">
<cfoutput>
    <ul>
        <cfloop query="qList">
            <li>#encodeForHTML(name)# (#type#)</li>
        </cfloop>
    </ul>
</cfoutput>
