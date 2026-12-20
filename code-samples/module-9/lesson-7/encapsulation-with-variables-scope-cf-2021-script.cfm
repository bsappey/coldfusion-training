<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Encapsulation with variables scope (CF 2021+)
  Verified: Adobe User Guide - Using ColdFusion Components.
--->

<cfscript>
	item = new components.ConfigItem();
	writeOutput("<p>Name: " & encodeForHTML(item.getName()) & "</p>");
	writeOutput("<p>Token prefix (from private <code>variables</code> via method): " &
		encodeForHTML(item.getTokenPrefix()) & "</p>");
</cfscript>
