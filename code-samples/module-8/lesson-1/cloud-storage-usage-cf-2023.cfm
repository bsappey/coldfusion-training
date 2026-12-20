<!---
  Auto-generated from modules-data.js (getModule8Data)
  codeTitle: Cloud Storage Usage (CF 2023+)
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<!--- Cloud Storage Configuration (CF 2023+) --->
<!--- Configure in CF Administrator or use cfsetup --->
<!--- Then use like local files --->
<cffile action="write" file="s3://mybucket/path/file.txt" output="Hello Cloud!">
<cffile action="read" file="s3://mybucket/path/file.txt" variable="content">
