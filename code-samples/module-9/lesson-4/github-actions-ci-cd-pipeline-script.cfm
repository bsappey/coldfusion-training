<!---
  Auto-generated from modules-data.js (getModule9Data)
  codeTitle: GitHub Actions CI/CD Pipeline
  Verify: Adobe ColdFusion User Guide (primary), CFDocs (secondary).
--->

<cfscript>
# .github/workflows/coldfusion-ci.yml
name: ColdFusion CI/CD

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Java
        uses: actions/setup-java@v3
        with:
          java-version: '11'
      
      - name: Run Tests
        run: |
          # Run ColdFusion unit tests
          # This would use TestBox or similar testing framework
          echo "Running tests..."
      
      - name: Build Docker Image
        run: |
          docker build -t myapp:${GITHUB_SHA} .
      
      - name: Push to Registry
        if: github.ref == 'refs/heads/main'
        run: |
          docker push myapp:${GITHUB_SHA}
      
  deploy:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - name: Deploy to Production
        run: |
          # Deploy to production server
          echo "Deploying to production..."
</cfscript>
