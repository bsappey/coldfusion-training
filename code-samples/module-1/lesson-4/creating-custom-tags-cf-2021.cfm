<!---
  Auto-generated from modules-data.js (getModule1Data)
  codeTitle: Creating Custom Tags (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Custom Tag: customButton.cfm --->
<cfparam name="Attributes.label" default="Click Me">
<cfparam name="Attributes.class" default="btn-primary">

<button class="#Attributes.class#">
    <cfoutput>#Attributes.label#</cfoutput>
</button>

<!--- Using the Custom Tag --->
<cf_customButton label="Submit" class="btn-success">
<cf_customButton label="Cancel" class="btn-secondary">
