<!---
  Auto-generated from modules-data.js (getModule8Data)
  codeTitle: Property Visibility Modifiers (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Property Visibility in CFCs (CF 2023+) --->
<cfcomponent>
    <!--- Public property (default) --->
    <cfproperty name="publicProperty" type="string">
    
    <!--- Private property --->
    <cfproperty name="privateProperty" type="string" access="private">
    
    <!--- Package-level property --->
    <cfproperty name="packageProperty" type="string" access="package">
    
    <cffunction name="getPrivateProperty" returntype="string" access="public">
        <cfreturn variables.privateProperty>
    </cffunction>
</cfcomponent>
