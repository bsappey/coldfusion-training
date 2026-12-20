<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: Environment Configuration Component
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Environment Configuration Component (CF 2021+) --->
<cfcomponent>
    <!--- Load configuration from environment variables --->
    <cfset variables.config = {
        environment: getEnvironmentVariable("APP_ENV", "development"),
        database: {
            host: getEnvironmentVariable("DB_HOST", "127.0.0.1"),
            name: getEnvironmentVariable("DB_NAME", "myapp"),
            user: getEnvironmentVariable("DB_USER", "cfuser"),
            password: getEnvironmentVariable("DB_PASSWORD", "")
        },
        api: {
            baseUrl: getEnvironmentVariable("API_BASE_URL", "http://127.0.0.1:8500"),
            apiKey: getEnvironmentVariable("API_KEY", "")
        },
        cache: {
            enabled: getEnvironmentVariable("CACHE_ENABLED", "true") EQ "true",
            ttl: val(getEnvironmentVariable("CACHE_TTL", "3600"))
        }
    }>
    
    <cffunction name="getConfig" returntype="struct">
        <cfreturn variables.config>
    </cffunction>
    
    <cffunction name="getDatabaseDSN" returntype="string">
        <cfreturn variables.config.database.name>
    </cffunction>
    
    <cffunction name="isProduction" returntype="boolean">
        <cfreturn variables.config.environment EQ "production">
    </cffunction>
</cfcomponent>
