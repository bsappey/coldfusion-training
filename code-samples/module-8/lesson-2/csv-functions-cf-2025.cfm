<!---
  Auto-generated from modules-data.js (getModule8Data)
  codeTitle: CSV Functions (CF 2025+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- CSV functions (CF 2025+) --->
<cfscript>
    // For demos, use the current template folder so files are web-accessible when appropriate
    baseDir = getDirectoryFromPath(getCurrentTemplatePath());

    // 1) Write a CSV from an array of arrays
    outCsv = baseDir & "demo-output.csv";
    data = [
        ["Name", "Age", "City"],
        ["John", "30", "NYC"],
        ["Jane", "25", "LA"]
    ];
    CSVWrite(data, "arrayOfCFArray", outCsv);

    // 2) Read the CSV back as a query
    // CSVRead(source, outputFormat [, rowFilter] [, csvFormatConfiguration])
    q = CSVRead(outCsv, "query");
    writeDump(q);

    // 3) Process a CSV row-by-row (no need to load whole file into memory)
    // CSVProcess(filePath, rowProcessor, rowFilter [, csvFormatConfiguration])
    valuesProcessed = 0;
    CSVProcess(
        outCsv,
        (row, rowNumber) => { valuesProcessed += arrayLen(row); },
        (row, rowNumber) => true,
        {}
    );
    writeOutput("<p>Cells processed: " & valuesProcessed & "</p>");
</cfscript>
<p><a href="demo-output.csv" target="_blank">Open generated CSV</a></p>
