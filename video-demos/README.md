# Video walkthroughs

These are the files shown in the AI training videos (modules 14 to 24). Each `module-N/walkthrough.cfm` builds a small result and renders it with `_page.cfm`.

Open them on your own server, for example `/video-demos/module-15/walkthrough.cfm`.

Before you run them, finish the AI setup in [SETUP.md](../SETUP.md): install the `ai` package, set your API key, and allow the document folders in `pathfilter.json`.

Notes:

- Modules 20 and 22 run without a model call.
- Module 23 shows the shared model being reused on the second page load.
- Module 21 posts to the local MCP endpoint, so the server must be running.
- Module 17 uses `module-17/TicketStatusTool.cfc`. Modules 18 and 20 read `module-18/docs/` and `module-20/docs/`. `00b-setup/pathfilter-snippet.txt` shows the path filter entry.
