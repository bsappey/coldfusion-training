<!---
  Video 04 tool. One remote method so the agent can look up a ticket.
  access="remote" is required for ColdFusion AI tool registration.
--->
<cfcomponent output="false">
	<cffunction name="getTicketStatus" access="remote" returntype="string" output="false">
		<cfargument name="ticketId" type="string" required="true">
		<cfset var id = trim(arguments.ticketId)>
		<cfif !len(id)>
			<cfreturn "unknown ticket">
		</cfif>
		<cfif compareNoCase(id, "TKT-12345") EQ 0>
			<cfreturn "in progress">
		</cfif>
		<cfreturn "open">
	</cffunction>
</cfcomponent>
