<!---
  Auto-generated from modules-data.js (getModule19Data)
  codeTitle: Word-based chunking (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CF 2025+ --->
<cfscript>
function chunkDocument(document, chunkSize) {
    if (arguments.chunkSize == null) arguments.chunkSize = 1000;
    var chunks = [];
    var words = listToArray(document, " ");
    var currentChunk = "";
    for (var word in words) {
        if (len(currentChunk) + len(word) + 1 > chunkSize) {
            arrayAppend(chunks, trim(currentChunk));
            currentChunk = word;
        } else {
            currentChunk = currentChunk & " " & word;
        }
    }
    if (len(currentChunk) > 0) arrayAppend(chunks, trim(currentChunk));
    return chunks;
}
</cfscript>
