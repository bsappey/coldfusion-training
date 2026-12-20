# Setup Guide

This guide gets the training site running on your machine, then turns on the AI modules (14 to 24).

## 1. Requirements

- Adobe ColdFusion 2025. The AI modules need an update that includes AI support. Module 14, lesson 6 explains this, and the Adobe release notes list the current minimum update.
- A modern browser.
- Java 17 if you use CommandBox (ColdFusion 2025 requires it).
- For the AI modules: your own OpenAI API key. Optional keys for Anthropic or Gemini are only used by a few Module 14 samples.

## 2. Run the site

### Option A: an installed ColdFusion server

1. Copy the `training` folder into the server's web root (for a default Windows install, `C:\ColdFusion2025\cfusion\wwwroot\training`). Keep the folder name `training`.
2. Open `http://localhost:8500/training/index.cfm`. The port depends on your install.

### Option B: CommandBox

1. Install [CommandBox](https://www.ortussolutions.com/products/commandbox).
2. In a terminal at the repository root (where `box.json` is), run:
   ```bash
   box server start
   ```
3. Open the URL that CommandBox prints. If the engine is older than the AI minimum, set `cfengine` to `adobe@2025` in `box.json` and `server.json`, then run `box server stop` and `box server start`.

### The sample database

`Application.cfc` registers an embedded Apache Derby datasource named `CFTrainingDSN`. The database files are created in `resources/database/Derby/` the first time the site starts. They are ignored by Git. Nothing else needs to be configured for the SQL samples.

## 3. Turn on the AI modules

Without these steps, the AI code samples show an "AI sample not executed" page instead of running. This is expected.

### 3.1 Install the AI package

Run this in a terminal from your ColdFusion install's `cfusion\bin` folder:

```bash
cfpm install ai
```

Or open the ColdFusion Administrator, go to Package Manager, and install the `ai` package. Then restart ColdFusion. If you skip the restart, `ChatModel` and `Agent` are reported as undefined.

### 3.2 Add your API key

Use one of these. Never put a key in `Application.cfc` or in any file that Git tracks.

- Set the environment variable `CF_TRAINING_OPENAI_API_KEY`, then restart ColdFusion so it sees the new value.
- Or copy `config/local-ai-secrets.cfm.example` to `config/local-ai-secrets.cfm`, and put your key in the copy. That file is ignored by Git.

### 3.3 Allow ColdFusion to read the sample documents

The RAG and document samples (modules 18 and 20) only read files from folders that ColdFusion allows. Open `cfusion/lib/pathfilter.json` in your ColdFusion install and add this site's `code-samples` folder to `documentaccesspaths`. Use forward slashes, end the path with `/**`, and put a semicolon after it:

```json
"documentaccesspaths": "C:/ColdFusion2025/cfusion/wwwroot/code-samples/**;",
```

Use your own install path. If other folders are already listed, keep them. If you also run the `video-demos` walkthroughs for modules 18 and 20, add `.../video-demos/**;` the same way. Restart ColdFusion after you save the file.

For CommandBox, the file is under the server's folder in your CommandBox home, for example `~/.CommandBox/server/<server-id>/.../lib/pathfilter.json`.

### 3.4 Restart and test

1. Restart ColdFusion so it reads the key and the path change.
2. Open a Module 15 sample from its lesson page. You should see a short reply from the model.
3. Open the Module 18 simple RAG sample. It should answer from the document in `code-samples/module-18/lesson-2/docs/`.

## 4. Module 21 (MCP)

The local MCP demo posts a `tools/list` request to `code-samples/module-21/lesson-1/mcp-endpoint.cfm` on the same server and port that you are using. `MCPClient` rejects localhost and private addresses, so the samples use a plain HTTP request to the local endpoint. Use `MCPClient` with a public HTTPS MCP server in production.

## 5. Video walkthroughs (optional)

`video-demos/` has the walkthrough pages shown in the AI training videos. Open `/video-demos/module-14/walkthrough.cfm` (and the same for modules 15 to 24) on your server to see each result in the browser.

## Troubleshooting

| Problem | Likely cause |
| --- | --- |
| `ChatModel` or `Agent` is undefined | The `ai` package is not installed, or ColdFusion was not restarted |
| "AI sample not executed" page | No API key found. Check the environment variable or `config/local-ai-secrets.cfm`, then restart |
| Module 18 or 20 sample reports a path or access error | `documentaccesspaths` in `pathfilter.json` is missing or ColdFusion was not restarted |
| `UnsupportedClassVersionError` (CommandBox) | The server is using Java 11. `server.json` and `box.json` request Java 17. Run `box server stop`, then `box server start` |
| A debug block appears at the bottom of pages | Turn off debug output in the ColdFusion Administrator under Debugging & Logging |
| Pages do not load | Check the port, and confirm `index.cfm` is at the web root |
| Progress is not saved | Allow localStorage in your browser |
| Lesson content does not load | Confirm `assets/js/modules-data.js` is present and loads before `module.js` |

## Adding or editing content

- Lessons are in `assets/js/modules-data.js`.
- Quiz questions are in `assets/js/quiz.js` (modules 1 and 13) and `assets/js/quiz-data.js` (all other modules).
