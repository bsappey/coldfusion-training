# ColdFusion Training Information for any Student

Student files for the ColdFusion training site. The AI training videos are hosted separately and are not included here.

Copy the `training` folder into the ColdFusion web root. Keep the folder name `training` so the addresses match the videos.

Example on a default Windows install:

```text
C:\ColdFusion2025\cfusion\wwwroot\training\index.cfm
```

Then open `http://localhost:8500/training/index.cfm`.

Setup steps, including the AI package and your own API key, are in [SETUP.md](SETUP.md).

A self-paced, browser-based ColdFusion training site. It runs on your own machine. Each module has lessons, runnable code samples (tag and script versions), and a quiz. Your progress is saved in your browser.

The course covers modules 0 to 25:

| Module | Topic |
| --- | --- |
| 0 | Welcome & Setup |
| 1 | What's New: Version Comparison |
| 2 | Migration & Compatibility |
| 3 | Language Fundamentals |
| 4 | Web & Application Structure |
| 5 | Data Connectivity & Manipulation |
| 6 | File & Document Operations |
| 7 | Cloud Storage Integration |
| 8 | Security Fundamentals |
| 9 | Object-Oriented Programming |
| 10 | ColdFusion ORM (Hibernate) |
| 11 | Asynchronous Programming & Event Gateways |
| 12 | Quality Assurance & Debugging |
| 13 | Advanced Topics |
| 14 | Introduction to AI in ColdFusion |
| 15 | Chat Models and Prompting |
| 16 | Agents and Conversational Memory |
| 17 | Function Tools and AI Orchestration |
| 18 | Retrieval Augmented Generation (RAG) |
| 19 | Vector Databases and Embeddings |
| 20 | Document Processing for AI |
| 21 | Model Context Protocol (MCP) |
| 22 | Guardrails for AI Ethics and Safety |
| 23 | Performance, Monitoring and AI Operations |
| 24 | Enterprise AI Patterns in ColdFusion |
| 25 | Projects & Labs |

## Quick start

1. Install Adobe ColdFusion 2025 (or use CommandBox). See [SETUP.md](SETUP.md).
2. Copy this `training` folder into the server web root. Keep the folder name `training`.
3. Open `training/index.cfm` in your browser. The address depends on your install, for example `http://localhost:8500/training/index.cfm`.

The non-AI modules need nothing else. The AI modules need the ColdFusion `ai` package and your own provider API key. [SETUP.md](SETUP.md) walks through every step.

## What is in this repository

| Folder | Purpose |
| --- | --- |
| `index.cfm`, `module.cfm`, `quiz.cfm` | The site pages |
| `modules/`, `quizzes/` | One page per module and per quiz |
| `assets/` | Styles, scripts, and the lesson content in `assets/js/modules-data.js` |
| `code-samples/` | The runnable samples that each lesson links to |
| `video-demos/` | The walkthrough files shown in the AI training videos |
| `config/` | Site settings and the example secrets file |
| `resources/` | The sample database setup |
| `components/`, `services/`, `gateways/`, `interfaces/`, `rest/` | Supporting components and services used by some code samples |

## Your API key

Never commit a key. Use the `CF_TRAINING_OPENAI_API_KEY` environment variable, or copy `config/local-ai-secrets.cfm.example` to `config/local-ai-secrets.cfm` and put your key in the copy. The copy is ignored by Git.

## License

See [LICENSE](LICENSE).
