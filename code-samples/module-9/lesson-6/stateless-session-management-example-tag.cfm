<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: Stateless Session Management Example
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Stateless Session with JWT (CF 2021+) --->
<cfcomponent>
    <!--- Generate JWT token for user session --->
    <cffunction name="createSessionToken" returntype="string">
        <cfargument name="userID" type="numeric" required="true">
        <cfargument name="username" type="string" required="true">
        
        <!--- Create JWT payload --->
        <cfset payload = {
            userID: arguments.userID,
            username: arguments.username,
            iat: dateDiff("s", createDate(1970, 1, 1), now()),
            exp: dateDiff("s", createDate(1970, 1, 1), dateAdd("h", 24, now()))
        }>
        
        <!--- Sign and encode JWT (using Java library) --->
        <cfset jwt = createObject("java", "io.jsonwebtoken.Jwts")>
        <cfset secret = getEnvironmentVariable("JWT_SECRET")>
        
        <cfreturn jwt.builder()
            .setClaims(payload)
            .signWith(jwt.secretKeyFor(jwt.SignatureAlgorithm.HS256))
            .compact()>
    </cffunction>
    
    <!--- Verify and decode JWT token --->
    <cffunction name="verifySessionToken" returntype="struct">
        <cfargument name="token" type="string" required="true">
        
        <cfset jwt = createObject("java", "io.jsonwebtoken.Jwts")>
        <cfset secret = getEnvironmentVariable("JWT_SECRET")>
        
        <cftry>
            <cfset claims = jwt.parser()
                .setSigningKey(secret)
                .parseClaimsJws(arguments.token)
                .getBody()>
            
            <cfreturn claims>
            <cfcatch>
                <cfthrow message="Invalid token">
            </cfcatch>
        </cftry>
    </cffunction>
    
    <!--- Store user data in cache (Redis) instead of session --->
    <cffunction name="storeUserData" returntype="void">
        <cfargument name="userID" type="numeric" required="true">
        <cfargument name="userData" type="struct" required="true">
        
        <!--- Store in Redis with TTL --->
        <cfset cacheKey = "user:#arguments.userID#">
        <cfset cachePut(cacheKey, arguments.userData, createTimeSpan(0, 1, 0, 0))>
    </cffunction>
</cfcomponent>
