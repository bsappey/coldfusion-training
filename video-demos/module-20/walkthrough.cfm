<!---
  Video 07 — Document processing
--->
<cfscript>
// 1. DocumentService loads files. It does not call a chat model.
docsDir = expandPath("./docs/");
docService = documentService();
documents = docService.load({ path: docsDir, pattern: "*.txt" });

// 2. Split so a short policy becomes more than one segment.
// This build requires chunkSize from 100 to 10000.
segments = docService.split(documents, { chunkSize: 200, chunkOverlap: 20 });
docService.close();

// 3. Show the first segment as text, whether the engine returns a string or a struct.
segmentText = function(required any segment) {
	if (isSimpleValue(segment)) {
		return toString(segment);
	}
	if (isStruct(segment)) {
		if (structKeyExists(segment, "text")) return toString(segment.text);
		if (structKeyExists(segment, "content")) return toString(segment.content);
		if (structKeyExists(segment, "pageContent")) return toString(segment.pageContent);
		return serializeJSON(segment);
	}
	return serializeJSON(segment);
};

firstSegment = arrayLen(segments) ? segmentText(segments[1]) : "(no segments)";

demo = {
	title: "Document processing",
	kicker: "Module 20 · ColdFusion 2025",
	points: [
		"load reads every text file in the docs folder.",
		"split cuts those documents into chunks.",
		"The page shows the count and the first chunk. Ingest into a vector store is a later step."
	],
	rows: [
		{ label: "Folder", value: "video-demos/module-20/docs" },
		{ label: "Documents loaded", value: toString(arrayLen(documents)) },
		{ label: "Segments", value: toString(arrayLen(segments)) }
	],
	result: firstSegment,
	note: "This page does not call a model. The working result is the first chunk."
};

include "../_page.cfm";
</cfscript>
