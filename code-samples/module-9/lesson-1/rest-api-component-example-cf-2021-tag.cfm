<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: REST API Component Example (CF 2021+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- REST API Component (CF 2021+) --->
<cfcomponent rest="true" restpath="/api/users">
    <!--- GET /api/users - List all users --->
    <cffunction name="getUsers" access="remote" httpmethod="GET" returntype="array" produces="application/json">
        <cfargument name="limit" type="numeric" default="10" restargsource="query">
        <cfargument name="offset" type="numeric" default="0" restargsource="query">
        
        <cfquery name="qUsers" datasource="mydb">
            SELECT userID, username, email, createdDate
            FROM users
            ORDER BY createdDate DESC
            LIMIT <cfqueryparam value="#arguments.limit#" cfsqltype="cf_sql_integer">
            OFFSET <cfqueryparam value="#arguments.offset#" cfsqltype="cf_sql_integer">
        </cfquery>
        
        <cfreturn qUsers>
    </cffunction>
    
    <!--- GET /api/users/{id} - Get single user --->
    <cffunction name="getUser" access="remote" httpmethod="GET" returntype="struct" produces="application/json" restpath="{id}">
        <cfargument name="id" type="numeric" required="true" restargsource="path">
        
        <cfquery name="qUser" datasource="mydb">
            SELECT userID, username, email, createdDate
            FROM users
            WHERE userID = <cfqueryparam value="#arguments.id#" cfsqltype="cf_sql_integer">
        </cfquery>
        
        <cfif qUser.recordCount EQ 0>
            <cfheader statuscode="404" statustext="Not Found">
            <cfreturn {error: "User not found"}>
        </cfif>
        
        <cfreturn qUser>
    </cffunction>
    
    <!--- POST /api/users - Create user --->
    <cffunction name="createUser" access="remote" httpmethod="POST" returntype="struct" produces="application/json" consumes="application/json">
        <cfargument name="body" type="struct" required="true" restargsource="body">
        
        <!--- Validate input --->
        <cfif NOT structKeyExists(arguments.body, "username") OR NOT structKeyExists(arguments.body, "email")>
            <cfheader statuscode="400" statustext="Bad Request">
            <cfreturn {error: "Username and email are required"}>
        </cfif>
        
        <cfquery name="qInsert" datasource="mydb" result="result">
            INSERT INTO users (username, email, createdDate)
            VALUES (
                <cfqueryparam value="#arguments.body.username#" cfsqltype="cf_sql_varchar">,
                <cfqueryparam value="#arguments.body.email#" cfsqltype="cf_sql_varchar">,
                <cfqueryparam value="#now()#" cfsqltype="cf_sql_timestamp">
            )
        </cfquery>
        
        <cfheader statuscode="201" statustext="Created">
        <cfreturn {id: result.generatedKey, message: "User created successfully"}>
    </cffunction>
    
    <!--- PUT /api/users/{id} - Update user --->
    <cffunction name="updateUser" access="remote" httpmethod="PUT" returntype="struct" produces="application/json" restpath="{id}" consumes="application/json">
        <cfargument name="id" type="numeric" required="true" restargsource="path">
        <cfargument name="body" type="struct" required="true" restargsource="body">
        
        <cfquery name="qUpdate" datasource="mydb" result="result">
            UPDATE users
            SET email = <cfqueryparam value="#arguments.body.email#" cfsqltype="cf_sql_varchar">
            WHERE userID = <cfqueryparam value="#arguments.id#" cfsqltype="cf_sql_integer">
        </cfquery>
        
        <cfif result.recordCount EQ 0>
            <cfheader statuscode="404" statustext="Not Found">
            <cfreturn {error: "User not found"}>
        </cfif>
        
        <cfreturn {message: "User updated successfully"}>
    </cffunction>
    
    <!--- DELETE /api/users/{id} - Delete user --->
    <cffunction name="deleteUser" access="remote" httpmethod="DELETE" returntype="struct" produces="application/json" restpath="{id}">
        <cfargument name="id" type="numeric" required="true" restargsource="path">
        
        <cfquery name="qDelete" datasource="mydb" result="result">
            DELETE FROM users
            WHERE userID = <cfqueryparam value="#arguments.id#" cfsqltype="cf_sql_integer">
        </cfquery>
        
        <cfif result.recordCount EQ 0>
            <cfheader statuscode="404" statustext="Not Found">
            <cfreturn {error: "User not found"}>
        </cfif>
        
        <cfheader statuscode="204" statustext="No Content">
        <cfreturn {message: "User deleted successfully"}>
    </cffunction>
</cfcomponent>
