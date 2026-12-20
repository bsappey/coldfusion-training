<!--- codeTitle: DocumentService split (CF 2025+) --->
<cfscript>
docService = documentService();
documents = docService.load({ path: expandPath("./docs/"), pattern: "*.txt" });
segments = docService.split(documents, { chunkSize: 500, chunkOverlap: 50 });
writeOutput("Segments: " & arrayLen(segments));
docService.close();
</cfscript>
