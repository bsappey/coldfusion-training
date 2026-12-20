<!---
  Auto-generated from modules-data.js (getModule7Data)
  codeTitle: Encapsulation with variables scope (CF 2021+)
  Verified: Adobe cfproperty reference (no access=); variables scope for private state.
--->

<cfset item = new components.ConfigItem()>
<cfoutput>
	<p>Name: #encodeForHTML(item.getName())#</p>
	<p>Private state is in <code>variables</code> (e.g. token prefix): #encodeForHTML(item.getTokenPrefix())#</p>
</cfoutput>
