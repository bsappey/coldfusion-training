<!---
  Auto-generated from modules-data.js (getModule3Data)
  codeTitle: Member functions and closures (CF 11+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
// Member style (CF 11+): mirrors arrayAppend(nums, 30)
nums = [10, 20];
nums.append(30);
writeOutput("len (.len): " & nums.len() & "<br>");

// Member iteration with a closure
nums.each(function(n) {
    writeOutput(n & " ");
});

// Procedural each + closure (element, index)
writeOutput("<br>");
arrayEach(["a", "b"], function(el, i) {
    writeOutput(i & ":" & el & " ");
});

// structEach + closure (key, value)
person = { name: "Sam", role: "dev" };
structEach(person, function(k, v) {
    writeOutput("<br>" & k & "=" & v);
});
</cfscript>
