<!---
  Auto-generated from modules-data.js (getModule2Data)
  codeTitle: Application.cfc Structure (CF 2021+)
  Mirrors module UI; deploy as Application.cfc at app root for real use.
  Verified: Adobe ColdFusion User Guide - Application.cfc lifecycle methods.
--->

<cfcontent type="text/html; charset=utf-8">

<cfscript>
scriptExample = "
// Application.cfc (script component body)
component {
    this.name = ""MyApplication"";
    this.applicationTimeout = createTimeSpan(0, 2, 0, 0);
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0);

    boolean function onApplicationStart() {
        application.initialized = true;
        application.startTime = now();
        return true;
    }

    void function onSessionStart() {
        // e.g. session.cart = [];
    }

    boolean function onRequestStart(required string targetPage) {
        return true;
    }

    void function onRequestEnd(required string targetPage) {
    }

    void function onSessionEnd() {
    }

    void function onApplicationEnd() {
    }

    void function onError(required any exception, required string eventName) {
        // WriteLog, cflog, or include a friendly error template
    }

    boolean function onMissingTemplate(required string targetPage) {
        return false; // return true if this method fully handled the response
    }
}";
writeOutput("<h2>Application.cfc (script outline)</h2>");
writeOutput("<pre>" & encodeForHTML(scriptExample) & "</pre>");
writeOutput("<p><strong>Note:</strong> Save as <code>Application.cfc</code> at the application root. Event methods are optional; ColdFusion invokes them automatically.</p>");
</cfscript>
