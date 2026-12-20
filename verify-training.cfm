<!---
  Training content verification page, confirms webroot and modules-data.js markers.
  Open: http://127.0.0.1:8080/verify-training.cfm
--->
<cfset webRoot = getDirectoryFromPath(getCurrentTemplatePath())>
<cfset modulesDataPath = expandPath("/assets/js/modules-data.js")>
<cfset modulesDataExists = fileExists(modulesDataPath)>
<cfset modulesDataText = "">
<cfif modulesDataExists>
    <cfset modulesDataText = fileRead(modulesDataPath)>
</cfif>

<cfset markers = [
    { key = "Compound Assignment Operators", label = "Module 3, compound operators (+=, &=)" },
    { key = "Ternary Operator", label = "Module 3, ternary operator" },
    { key = "Caching: Object Cache", label = "Module 4, caching lesson" },
    { key = "cfdump color coding by type", label = "Module 12, cfdump colors" },
    { key = "Login with sessionRotate and logout with sessionInvalidate", label = "Module 4, login/logout" }
]>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Training content verification</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
    <div class="container" style="max-width: 900px;">
        <h1 class="h3">Training content verification</h1>
        <p class="text-muted">Use this page to confirm the server is reading <strong>this</strong> copy of the training app.</p>

        <cfoutput>
        <table class="table table-bordered mt-4">
            <tbody>
                <tr>
                    <th scope="row">Web root (this template)</th>
                    <td><code>#encodeForHTML(webRoot)#</code></td>
                </tr>
                <tr>
                    <th scope="row">modules-data.js path</th>
                    <td><code>#encodeForHTML(modulesDataPath)#</code></td>
                </tr>
                <tr>
                    <th scope="row">File exists</th>
                    <td>#modulesDataExists ? "Yes" : "<span class='text-danger'>No</span>"#</td>
                </tr>
                <cfif modulesDataExists>
                    <tr>
                        <th scope="row">File size (bytes)</th>
                        <td>#len(modulesDataText)# <cfif len(modulesDataText) GTE 730000><span class="badge bg-success">version 4 size OK</span><cfelseif len(modulesDataText) LT 700000><span class="badge bg-warning">likely old copy (~686k)</span></cfif></td>
                    </tr>
                    <tr>
                        <th scope="row">Last modified</th>
                        <td>#dateTimeFormat(getFileInfo(modulesDataPath).lastmodified, "yyyy-mm-dd HH:nn:ss")#</td>
                    </tr>
                </cfif>
            </tbody>
        </table>

        <h2 class="h5 mt-4">Content markers in modules-data.js</h2>
        <table class="table table-sm">
            <thead><tr><th>Topic</th><th>Found on disk</th></tr></thead>
            <tbody>
                <cfloop array="#markers#" index="m">
                    <tr>
                        <td>#encodeForHTML(m.label)#</td>
                        <td>
                            <cfif modulesDataExists AND findNoCase(m.key, modulesDataText)>
                                <span class="text-success">Yes</span>
                            <cfelse>
                                <span class="text-danger">No</span>
                            </cfif>
                        </td>
                    </tr>
                </cfloop>
            </tbody>
        </table>
        </cfoutput>

        <h2 class="h5 mt-4">Where to look in the UI</h2>
        <ul>
            <li><a href="modules/module-3.cfm">Module 3</a>, scroll to lesson <strong>2.0 Expressions and Operators</strong> → section <strong>Compound Assignment Operators</strong></li>
            <li><a href="modules/module-3.cfm">Module 3</a>, lesson <strong>4.0 Flow Control</strong> → <strong>Ternary Operator</strong></li>
            <li><a href="modules/module-4.cfm">Module 4</a>, <strong>Caching</strong> and <strong>Login with sessionRotate</strong> lessons</li>
            <li><a href="assets/js/modules-data.js" target="_blank">Open modules-data.js raw</a>, search for <code>Compound Assignment</code></li>
        </ul>

        <p class="mt-4"><a class="btn btn-primary" href="index.cfm">Back to training home</a></p>
    </div>
</body>
</html>
