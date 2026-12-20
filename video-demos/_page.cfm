<!---
  Shared result page for the video demos.
  The recording stays on the walkthrough file. This template only paints the browser view.
--->
<cfparam name="demo" type="struct">
<cfset demo.kicker = structKeyExists(demo, "kicker") ? demo.kicker : "ColdFusion 2025">
<cfset demo.points = structKeyExists(demo, "points") && isArray(demo.points) ? demo.points : []>
<cfset demo.rows = structKeyExists(demo, "rows") && isArray(demo.rows) ? demo.rows : []>
<cfset demo.note = structKeyExists(demo, "note") ? demo.note : "">
<cfcontent type="text/html; charset=utf-8" reset="true">
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title><cfoutput>#encodeForHTML(demo.title)#</cfoutput></title>
	<style>
		body { margin: 0; font-family: "Segoe UI", sans-serif; background: #f4f6f8; color: #1b1f24; }
		main { max-width: 880px; margin: 32px auto; padding: 0 24px 48px; }
		.kicker { letter-spacing: .04em; text-transform: uppercase; color: #5c6770; font-size: 13px; }
		h1 { font-size: 32px; line-height: 1.2; margin: 8px 0 20px; }
		ol { font-size: 18px; line-height: 1.45; }
		table { width: 100%; border-collapse: collapse; background: #fff; }
		th, td { text-align: left; vertical-align: top; padding: 12px 14px; border-bottom: 1px solid #e3e7eb; font-size: 18px; }
		th { width: 220px; color: #334; }
		.result { margin-top: 20px; background: #fff; border-left: 6px solid #c43b1c; padding: 16px 18px; }
		.result h2 { margin: 0 0 8px; font-size: 14px; letter-spacing: .04em; text-transform: uppercase; color: #5c6770; }
		.result p { margin: 0; font-size: 22px; line-height: 1.4; }
		.note { margin-top: 16px; color: #5c6770; font-size: 15px; }
	</style>
</head>
<body>
<main>
	<p class="kicker"><cfoutput>#encodeForHTML(demo.kicker)#</cfoutput></p>
	<h1><cfoutput>#encodeForHTML(demo.title)#</cfoutput></h1>
	<cfif arrayLen(demo.points)>
		<ol>
			<cfloop array="#demo.points#" index="point">
				<li><cfoutput>#encodeForHTML(point)#</cfoutput></li>
			</cfloop>
		</ol>
	</cfif>
	<cfif arrayLen(demo.rows)>
		<table>
			<cfloop array="#demo.rows#" index="row">
				<tr>
					<th><cfoutput>#encodeForHTML(row.label)#</cfoutput></th>
					<td><cfoutput>#encodeForHTML(row.value)#</cfoutput></td>
				</tr>
			</cfloop>
		</table>
	</cfif>
	<div class="result">
		<h2>Working result</h2>
		<p><cfoutput>#encodeForHTML(demo.result)#</cfoutput></p>
	</div>
	<cfif len(demo.note)>
		<p class="note"><cfoutput>#encodeForHTML(demo.note)#</cfoutput></p>
	</cfif>
</main>
</body>
</html>
