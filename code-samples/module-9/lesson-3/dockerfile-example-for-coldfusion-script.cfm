<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: Dockerfile Example for ColdFusion
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
# Dockerfile for ColdFusion Application (CF 2023+)
# Use Adobe's official ColdFusion image
FROM adobe/coldfusion:2023

# Set working directory
WORKDIR /app

# Copy application files
COPY ./myapp /app/

# Copy configuration
COPY ./config/application.properties /opt/coldfusion/cfusion/bin/

# Expose port
EXPOSE 8500

# Start ColdFusion
CMD ["/opt/coldfusion/cfusion/bin/coldfusion", "start"]
</cfscript>
