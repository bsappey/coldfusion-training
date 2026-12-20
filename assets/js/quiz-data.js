/**
 * Supplemental quiz bank loaded before quiz.js.
 * Core quizzes for modules 3 (Language) and 14 (AI intro) remain in quiz.js.
 * Verify answers against Adobe ColdFusion User Guide (primary) and CFDocs (secondary).
 */
window.CFTraining = window.CFTraining || {};
CFTraining.quizQuestionsByModule = {
    0: {
        questions: [
            {
                question: 'Which file extension is most commonly used for ColdFusion markup pages?',
                type: 'single',
                answers: [
                    { text: '.html', value: 'a' },
                    { text: '.cfm', value: 'b' },
                    { text: '.jsp', value: 'c' },
                    { text: '.php', value: 'd' }
                ],
                correct: 'b',
                explanation: 'ColdFusion pages typically use the <code>.cfm</code> extension. See Adobe docs on developing CFML applications.'
            },
            {
                question: 'When testing a site locally, where do training files usually live relative to the ColdFusion web root?',
                type: 'single',
                answers: [
                    { text: 'Under the JVM <code>bin</code> folder', value: 'a' },
                    { text: 'Under the web root (for example <code>wwwroot</code>) so URLs map to those files', value: 'b' },
                    { text: 'Only inside <code>/WEB-INF</code>', value: 'c' },
                    { text: 'In any folder; ColdFusion finds them automatically', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Files must be reachable via the web server document root for the URL you use in the browser.'
            },
            {
                question: 'Which practice helps when learning ColdFusion across versions?',
                type: 'single',
                answers: [
                    { text: 'Ignore version badges in lessons', value: 'a' },
                    { text: 'Check which ColdFusion version a feature requires before using it', value: 'b' },
                    { text: 'Always use the oldest syntax only', value: 'c' },
                    { text: 'Avoid reading official documentation', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Features differ by release; use version indicators and the Adobe User Guide for authoritative behavior.'
            }
        ]
    },
    4: {
        questions: [
            {
                question: 'Which scope holds data submitted from an HTML form (default form method)?',
                type: 'single',
                answers: [
                    { text: 'Session', value: 'a' },
                    { text: 'Form', value: 'b' },
                    { text: 'Application', value: 'c' },
                    { text: 'Server', value: 'd' }
                ],
                correct: 'b',
                explanation: 'For typical form posts, use the <code>form</code> scope (tag: Form scope) to read submitted fields.'
            },
            {
                question: 'What is a primary purpose of <code>&lt;cfoutput&gt;</code>?',
                type: 'single',
                answers: [
                    { text: 'Define a database connection', value: 'a' },
                    { text: 'Render evaluated expressions and variables to the response', value: 'b' },
                    { text: 'Redirect the user to another URL', value: 'c' },
                    { text: 'Compile Java source files', value: 'd' }
                ],
                correct: 'b',
                explanation: '<code>cfoutput</code> outputs content and evaluates <code>#variables#</code> in the output stream.'
            },
            {
                question: 'Which choice best describes the Session scope?',
                type: 'single',
                answers: [
                    { text: 'Shared by all users forever', value: 'a' },
                    { text: 'Data that persists for a single user across requests in the same session', value: 'b' },
                    { text: 'Read-only constants for the JVM', value: 'c' },
                    { text: 'Only available inside <code>cfquery</code>', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Session scope stores per-user data for the lifetime of the session (see Adobe docs on using scopes).'
            }
        ]
    },
    5: {
        questions: [
            {
                question: 'Why is <code>cfqueryparam</code> recommended for dynamic SQL values?',
                type: 'single',
                answers: [
                    { text: 'It speeds up DNS lookups', value: 'a' },
                    { text: 'It helps prevent SQL injection by binding parameters safely', value: 'b' },
                    { text: 'It replaces the need for a datasource', value: 'c' },
                    { text: 'It only works with NoSQL', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Use <code>cfqueryparam</code> to bind values and reduce injection risk. Verify details in the Adobe User Guide.'
            },
            {
                question: 'Which tag runs a SQL statement against a datasource?',
                type: 'single',
                answers: [
                    { text: '<code>&lt;cfhttp&gt;</code>', value: 'a' },
                    { text: '<code>&lt;cfquery&gt;</code>', value: 'b' },
                    { text: '<code>&lt;cfsavecontent&gt;</code>', value: 'c' },
                    { text: '<code>&lt;cfmail&gt;</code>', value: 'd' }
                ],
                correct: 'b',
                explanation: '<code>cfquery</code> executes SQL and returns a query object.'
            },
            {
                question: 'In ColdFusion, a structure is most similar to:',
                type: 'single',
                answers: [
                    { text: 'A fixed-length string only', value: 'a' },
                    { text: 'A collection of key/value pairs', value: 'b' },
                    { text: 'A binary image buffer only', value: 'c' },
                    { text: 'A compiled CFC file only', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Structures map keys to values and are widely used for JSON-like data.'
            }
        ]
    },
    6: {
        questions: [
            {
                question: 'Which tag is commonly used to read or write files on the server filesystem (with appropriate permissions)?',
                type: 'single',
                answers: [
                    { text: '<code>&lt;cffile&gt;</code>', value: 'a' },
                    { text: '<code>&lt;cfpdf&gt;</code> only', value: 'b' },
                    { text: '<code>&lt;cfajax&gt;</code>', value: 'c' },
                    { text: '<code>&lt;cfchart&gt;</code> only', value: 'd' }
                ],
                correct: 'a',
                explanation: '<code>cffile</code> handles file operations; always follow server sandbox and security settings.'
            },
            {
                question: 'ColdFusion can generate PDF output using:',
                type: 'single',
                answers: [
                    { text: '<code>&lt;cfpdf&gt;</code> and related PDF features (version-dependent)', value: 'a' },
                    { text: 'Only client-side JavaScript', value: 'b' },
                    { text: '<code>&lt;cfquery&gt;</code> alone', value: 'c' },
                    { text: 'HTML comments only', value: 'd' }
                ],
                correct: 'a',
                explanation: 'See Adobe documentation for PDF generation features available in your ColdFusion version.'
            },
            {
                question: 'Before writing user-controlled paths to disk, you should:',
                type: 'single',
                answers: [
                    { text: 'Trust the path completely', value: 'a' },
                    { text: 'Validate and canonicalize paths to avoid directory traversal', value: 'b' },
                    { text: 'Disable all logging', value: 'c' },
                    { text: 'Always use the temp directory without checks', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Treat file paths as untrusted input; combine validation with OS and sandbox permissions.'
            }
        ]
    },
    7: {
        questions: [
            {
                question: 'Cloud storage integration (for example S3-style APIs) in ColdFusion is primarily a:',
                type: 'single',
                answers: [
                    { text: 'CF 6 feature with no configuration', value: 'a' },
                    { text: 'Feature set that depends on version and documented cloud connectors', value: 'b' },
                    { text: 'Purely client-side feature', value: 'c' },
                    { text: 'Replacement for relational databases in all cases', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Check the Adobe User Guide for your CF version for supported cloud services and configuration.'
            },
            {
                question: 'Credentials for cloud APIs should be stored:',
                type: 'single',
                answers: [
                    { text: 'In source code committed to Git', value: 'a' },
                    { text: 'In environment-specific secure configuration outside the repo', value: 'b' },
                    { text: 'In HTML comments', value: 'c' },
                    { text: 'In client-side JavaScript only', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Never hardcode secrets; use secure configuration appropriate to your deployment.'
            },
            {
                question: 'When uploading files to object storage, what should you still validate?',
                type: 'single',
                answers: [
                    { text: 'Nothing; the cloud provider validates everything', value: 'a' },
                    { text: 'Content type, size, and authorization on your application side', value: 'b' },
                    { text: 'Only the file color depth', value: 'c' },
                    { text: 'Only the browser user-agent string', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Application-layer validation and authorization remain your responsibility.'
            }
        ]
    },
    8: {
        questions: [
            {
                question: 'Which function is commonly used to encode output for HTML context to reduce XSS risk?',
                type: 'single',
                answers: [
                    { text: '<code>encodeForHTML()</code>', value: 'a' },
                    { text: '<code>trim()</code> only', value: 'b' },
                    { text: '<code>randRange()</code>', value: 'c' },
                    { text: '<code>listLen()</code>', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use context-appropriate encoding functions (for example <code>encodeForHTML</code>) per Adobe security guidance.'
            },
            {
                question: 'Authentication logic should generally live:',
                type: 'single',
                answers: [
                    { text: 'Only in CSS files', value: 'a' },
                    { text: 'On the server after validating credentials safely', value: 'b' },
                    { text: 'Only in URL fragments (#)', value: 'c' },
                    { text: 'In client storage with no hashing', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Enforce authentication and authorization on the server; never rely on hidden fields alone.'
            },
            {
                question: 'User input used in SQL should be:',
                type: 'single',
                answers: [
                    { text: 'Concatenated directly into the SQL string', value: 'a' },
                    { text: 'Passed via <code>cfqueryparam</code> (or equivalent safe APIs)', value: 'b' },
                    { text: 'Ignored', value: 'c' },
                    { text: 'Base64-encoded only, without validation', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Parameterize queries to mitigate SQL injection.'
            }
        ]
    },
    9: {
        questions: [
            {
                question: 'In ColdFusion, reusable object-oriented code is commonly implemented with:',
                type: 'single',
                answers: [
                    { text: 'CFCs (<code>.cfc</code>)', value: 'a' },
                    { text: 'Only <code>.css</code> files', value: 'b' },
                    { text: 'Batch files only', value: 'c' },
                    { text: 'Excel macros only', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Components (CFCs) encapsulate methods and data; see Adobe docs on building components.'
            },
            {
                question: 'What does <code>extends</code> on a component indicate?',
                type: 'single',
                answers: [
                    { text: 'Inheritance from a parent component', value: 'a' },
                    { text: 'A database index', value: 'b' },
                    { text: 'A PDF font embedding', value: 'c' },
                    { text: 'A REST status code', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Component inheritance follows the <code>extends</code> attribute in the component declaration.'
            },
            {
                question: 'A good reason to separate business logic from display code is:',
                type: 'single',
                answers: [
                    { text: 'To make testing and maintenance harder', value: 'a' },
                    { text: 'To improve testability, reuse, and clearer structure', value: 'b' },
                    { text: 'To remove all security controls', value: 'c' },
                    { text: 'To forbid use of CFCs', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Layered design (services, views) is standard practice in CF applications.'
            }
        ]
    },
    1: {
        questions: [
            {
                question: 'When comparing ColdFusion versions, you should rely on:',
                type: 'single',
                answers: [
                    { text: 'Random forum posts only', value: 'a' },
                    { text: 'Adobe release notes and the User Guide for your target version', value: 'b' },
                    { text: 'Guessing based on file size', value: 'c' },
                    { text: 'The JVM minor version only', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Official Adobe documentation is authoritative for feature availability and behavior.'
            },
            {
                question: 'Newer ColdFusion versions may introduce:',
                type: 'single',
                answers: [
                    { text: 'Breaking changes; always review migration notes when upgrading', value: 'a' },
                    { text: 'Identical behavior for every deprecated feature without review', value: 'b' },
                    { text: 'No configuration changes ever', value: 'c' },
                    { text: 'Automatic rewrite of all legacy CFML', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Plan upgrades using Adobe migration and compatibility documentation.'
            },
            {
                question: 'Version badges in this training indicate:',
                type: 'single',
                answers: [
                    { text: 'Which CF releases the lesson material is written for', value: 'a' },
                    { text: 'The year the author was born', value: 'b' },
                    { text: 'Bootstrap versions only', value: 'c' },
                    { text: 'Database port numbers', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use badges as a guide; confirm against Adobe docs for your deployment.'
            }
        ]
    },
    13: {
        questions: [
            {
                question: 'A ColdFusion REST CFC method is typically exposed with:',
                type: 'single',
                answers: [
                { text: 'access="remote" and REST annotations / restInitApplication settings', value: 'a' },
                { text: 'access="private" only', value: 'b' },
                { text: 'cfschedule exclusively', value: 'c' },
                { text: 'ORM lazy loading', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 13 focuses on REST and modern deployment patterns.'
            },
            {
                question: 'Docker images for ColdFusion help primarily with:',
                type: 'single',
                answers: [
                { text: 'Consistent, portable runtime environments across machines', value: 'a' },
                { text: 'Replacing all SQL with YAML', value: 'b' },
                { text: 'Disabling HTTPS forever', value: 'c' },
                { text: 'Removing Application.cfc', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Containers are covered in the Module 13 deployment lessons.'
            },
            {
                question: 'Stateless API design prefers:',
                type: 'single',
                answers: [
                { text: 'Tokens/claims (e.g. JWT) over sticky server sessions for scale-out', value: 'a' },
                { text: 'Storing all client state only in server RAM with no expiry', value: 'b' },
                { text: 'Disabling load balancers', value: 'c' },
                { text: 'Embedding DB passwords in URLs', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 13 teaches stateless patterns for horizontal scale.'
            }
        ]
    },

    14: {
        questions: [
            {
                question: 'ColdFusion AI features require which package install baseline in this course?',
                type: 'single',
                answers: [
                { text: 'ColdFusion 2025 with the ai package (CFPM)', value: 'a' },
                { text: 'Only ColdFusion 2018 without packages', value: 'b' },
                { text: 'A browser-only JavaScript SDK', value: 'c' },
                { text: 'Oracle Instant Client', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 14 covers architecture and CFPM; ChatModel details are Module 15.'
            },
            {
                question: 'Vendor-neutral AI design means:',
                type: 'single',
                answers: [
                { text: 'Provider and model live in config; app code calls ChatModel/Agent APIs', value: 'a' },
                { text: 'You hard-code OpenAI URLs in every page', value: 'b' },
                { text: 'You must rewrite pages to switch models', value: 'c' },
                { text: 'Only Ollama is supported', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Change config, not page code.'
            },
            {
                question: 'Which layer is primarily covered later in Module 18–20?',
                type: 'single',
                answers: [
                { text: 'RAG / VectorStore / DocumentService', value: 'a' },
                { text: 'cfqueryparam only', value: 'b' },
                { text: 'ORM entity mapping', value: 'c' },
                { text: 'PDF generation', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 14 only maps the layers.'
            }
        ]
    },

    15: {
        questions: [
            {
                question: 'Which function creates a configured LLM chat instance?',
                type: 'single',
                answers: [
                { text: '<code>ChatModel()</code>', value: 'a' },
                { text: '<code>cfhttp()</code>', value: 'b' },
                { text: '<code>cfhttp</code> only', value: 'c' },
                { text: '<code>VectorStore()</code>', value: 'd' }
                ],
                correct: 'a',
                explanation: 'ChatModel(config) returns a chat model you call with .chat().'
            },
            {
                question: 'A raw ChatModel instance is typically:',
                type: 'single',
                answers: [
                { text: 'Stateful with built-in multi-user memory', value: 'a' },
                { text: 'Stateless, so each .chat() call stands alone unless you add Agent memory', value: 'b' },
                { text: 'Able to retry failed calls with no configuration', value: 'c' },
                { text: 'Limited to one call per application scope', value: 'd' }
                ],
                correct: 'b',
                explanation: 'Use Agent() when you need conversation memory, personas, or tools.'
            },
            {
                question: 'Which config key commonly requests JSON-shaped model output?',
                type: 'single',
                answers: [
                { text: 'responseFormat (for example "json")', value: 'a' },
                { text: 'cfcontent type on the response', value: 'b' },
                { text: 'serializeJSON on the config struct', value: 'c' },
                { text: 'this.datasource in Application.cfc', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Set responseFormat in the ChatModel config and still validate the returned text.'
            },
            {
                question: 'temperature in ChatModel config mainly controls:',
                type: 'single',
                answers: [
                { text: 'How deterministic vs creative the sampling is', value: 'a' },
                { text: 'How many retries the client attempts', value: 'b' },
                { text: 'The embedding vector dimension', value: 'c' },
                { text: 'The request timeout in seconds', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Lower temperature for factual answers; higher for more varied wording.'
            },
            {
                question: 'maxTokens is used to:',
                type: 'single',
                answers: [
                { text: 'Cap how many tokens the model may generate in a response', value: 'a' },
                { text: 'Set the vector store dimension', value: 'b' },
                { text: 'Limit concurrent CF threads globally', value: 'c' },
                { text: 'Truncate the system message', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Bounding maxTokens controls cost and latency for each call.'
            },
            {
                question: 'Where should provider API keys live in a training or production app?',
                type: 'single',
                answers: [
                { text: 'Environment variables or a gitignored secrets file, never in source', value: 'a' },
                { text: 'Hardcoded in every .cfm sample', value: 'b' },
                { text: 'In the browser query string', value: 'c' },
                { text: 'In a public README beside the samples', value: 'd' }
                ],
                correct: 'a',
                explanation: 'This training app uses CF_TRAINING_OPENAI_API_KEY or config/local-ai-secrets.cfm.'
            },
            {
                question: 'Prompt design for production should include:',
                type: 'single',
                answers: [
                { text: 'Clarity, safety boundaries, and logging/observability', value: 'a' },
                { text: 'Maximum possible tokens with no limits', value: 'b' },
                { text: 'API keys inside the user message', value: 'c' },
                { text: 'One vague sentence with no output format', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Treat prompts like other application input: validate and monitor them.'
            }
        ]
    },
    16: {
        questions: [
            {
                question: 'Agent() primarily adds which capability over a bare ChatModel?',
                type: 'single',
                answers: [
                { text: 'Conversation memory, personas, and (later) tools', value: 'a' },
                { text: 'PDF rendering only', value: 'b' },
                { text: 'Automatic database schema migration', value: 'c' },
                { text: 'Removing the need for an API key', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 16 owns memory and personas; tools are Module 17.'
            },
            {
                question: 'messageWindowChatMemory typically limits history by:',
                type: 'single',
                answers: [
                { text: 'maxMessages (and often perUser)', value: 'a' },
                { text: 'maxPDFPages', value: 'b' },
                { text: 'ORM flush mode', value: 'c' },
                { text: 'HTTP status codes only', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Keep a bounded window of turns per user.'
            },
            {
                question: 'agent.systemMessage() is used to:',
                type: 'single',
                answers: [
                { text: 'Set a lasting persona/tone for later chat turns', value: 'a' },
                { text: 'Install the ai package', value: 'b' },
                { text: 'Create a VectorStore', value: 'c' },
                { text: 'Replace encodeForHTML', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Persona belongs on Agent; ChatModel stays stateless.'
            },
            {
                question: 'A stable userId for agent.chat() should usually come from:',
                type: 'single',
                answers: [
                { text: 'The logged-in user/session identity', value: 'a' },
                { text: 'A random value on every keystroke with no persistence', value: 'b' },
                { text: 'The VectorStore collection name', value: 'c' },
                { text: 'The CF Admin password', value: 'd' }
                ],
                correct: 'a',
                explanation: 'perUser memory keys off userId.'
            },
            {
                question: 'Which module covers registering function-tool CFCs?',
                type: 'single',
                answers: [
                { text: 'Module 17', value: 'a' },
                { text: 'Module 15 only', value: 'b' },
                { text: 'Module 19 only', value: 'c' },
                { text: 'Module 5', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 16 introduces Agent memory and personas; Module 17 covers TOOLS registration.'
            }
        ]
    },

    17: {
        questions: [
            {
                question: 'Function tools let the model:',
                type: 'single',
                answers: [
                { text: 'Call your CFC methods with structured arguments', value: 'a' },
                { text: 'Bypass all authorization automatically', value: 'b' },
                { text: 'Execute arbitrary OS commands by default', value: 'c' },
                { text: 'Write directly to the vector store index', value: 'd' }
                ],
                correct: 'a',
                explanation: 'You still validate and authorize inside each tool method.'
            },
            {
                question: 'A good tool DESCRIPTION should:',
                type: 'single',
                answers: [
                { text: 'Describe when to use the tool in scenario language', value: 'a' },
                { text: 'Be empty so the model invents usage', value: 'b' },
                { text: 'Contain the API key', value: 'c' },
                { text: 'Repeat the method name and nothing else', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Without a clear description the model may never call the tool.'
            },
            {
                question: 'Wrapping an HTTP API as a tool means:',
                type: 'single',
                answers: [
                { text: 'The CFC method calls the API server-side and returns a concise result', value: 'a' },
                { text: 'The browser calls the third-party API with your secret key', value: 'b' },
                { text: 'You paste the API key into the prompt', value: 'c' },
                { text: 'You return the raw HTTP response body to the model', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Keep credentials in config; the tool is a controlled proxy.'
            },
            {
                question: 'Tool arguments from the model should be treated as:',
                type: 'single',
                answers: [
                { text: 'Untrusted input, so validate type, format, and authorization', value: 'a' },
                { text: 'Always safe because the LLM wrote them', value: 'b' },
                { text: 'Optional to validate', value: 'c' },
                { text: 'Validated only when the tool writes data', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Models can hallucinate parameters; your CFC enforces the rules.'
            },
            {
                question: 'Prompt/response policy CFCs (guardrails) belong in which module relative to tools?',
                type: 'single',
                answers: [
                { text: 'Module 22 (Guardrails); Module 17 still validates tool args and authorization', value: 'a' },
                { text: 'Only Module 17; guardrails are not a separate topic', value: 'b' },
                { text: 'Only Module 15 ChatModel', value: 'c' },
                { text: 'Only Module 19 VectorStore', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Tool privilege stays in Module 17; input/output validate() chains are Module 22.'
            },
            {
                question: 'Exposing too many overlapping tools often causes:',
                type: 'single',
                answers: [
                { text: 'The model to pick the wrong tool or skip tools', value: 'a' },
                { text: 'Fewer tokens in the system message', value: 'b' },
                { text: 'Automatic retry of failed tool calls', value: 'c' },
                { text: 'Shorter tool descriptions', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Add tools incrementally with distinct descriptions and test real phrases.'
            },
            {
                question: 'Which practice belongs in every mutating tool?',
                type: 'single',
                answers: [
                { text: 'Authorize the current user before changing data', value: 'a' },
                { text: 'Return full database dumps to the model', value: 'b' },
                { text: 'Skip logging', value: 'c' },
                { text: 'Hardcode admin credentials in the DESCRIPTION', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Least privilege and audit logging keep agentic apps safer.'
            }
        ]
    },
    18: {
        questions: [
            {
                question: 'RAG stands for:',
                type: 'single',
                answers: [
                { text: 'Retrieval Augmented Generation', value: 'a' },
                { text: 'Random Access Gateway', value: 'b' },
                { text: 'Recursive Application Graph', value: 'c' },
                { text: 'Runtime Allocation Grid', value: 'd' }
                ],
                correct: 'a',
                explanation: 'You retrieve your content, then generate an answer grounded in it.'
            },
            {
                question: 'simpleRAG() is best described as:',
                type: 'single',
                answers: [
                { text: 'A high-level ingest + ask/chat pipeline over a document source', value: 'a' },
                { text: 'A replacement for cfquery', value: 'b' },
                { text: 'A wrapper around cfhttp for provider APIs', value: 'c' },
                { text: 'A vector store provider', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Pass a source path, a ChatModel, optional minScore/maxResults, then ingest and ask.'
            },
            {
                question: 'Before ask()/chat() after ingestAsync(), you should:',
                type: 'single',
                answers: [
                { text: 'Call future.get() (or otherwise wait) so indexing finished', value: 'a' },
                { text: 'Delete the vector store', value: 'b' },
                { text: 'Disable embeddings', value: 'c' },
                { text: 'Clear application scope', value: 'd' }
                ],
                correct: 'a',
                explanation: 'ingestAsync returns a Future; waiting ensures retrieval sees the index.'
            },
            {
                question: 'ColdFusion only loads simpleRAG document folders that are:',
                type: 'single',
                answers: [
                { text: 'Listed in documentaccesspaths in pathfilter.json', value: 'a' },
                { text: 'Anywhere on the internet without config', value: 'b' },
                { text: 'Only inside the ColdFusion wwwroot', value: 'c' },
                { text: 'Only under the AI package install folder', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Classroom setups allow code-samples/** after updating pathfilter.json and restarting CF.'
            },
            {
                question: 'ask() on a simpleRAG service is typically used for:',
                type: 'single',
                answers: [
                { text: 'One-shot grounded Q&A', value: 'a' },
                { text: 'Warming the embedding cache', value: 'b' },
                { text: 'Re-indexing the source folder on each request', value: 'c' },
                { text: 'Streaming partial tokens to the browser', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use chat() when you need multi-turn dialogue on the same RAG bot.'
            },
            {
                question: 'For local demos without Milvus or Pinecone, prefer:',
                type: 'single',
                answers: [
                { text: 'INMEMORY VectorStore (or simpleRAG defaults)', value: 'a' },
                { text: 'Production-only hosted stores with no fallback', value: 'b' },
                { text: 'Storing vectors in session scope', value: 'c' },
                { text: 'Skipping embeddings entirely', value: 'd' }
                ],
                correct: 'a',
                explanation: 'INMEMORY is for learning; production should use a persistent provider.'
            },
            {
                question: 'getStatistics() after ingest helps you:',
                type: 'single',
                answers: [
                { text: 'Inspect documents loaded / segments ingested / status for the last run', value: 'a' },
                { text: 'Change the embedding model at runtime', value: 'b' },
                { text: 'Estimate token cost per query', value: 'c' },
                { text: 'Rebuild the index automatically', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Dump or log stats once in your environment, because field names can vary slightly by build.'
            }
        ]
    },
    19: {
        questions: [
            {
                question: 'VectorStore() is used to:',
                type: 'single',
                answers: [
                { text: 'Store embeddings and run similarity search', value: 'a' },
                { text: 'Replace all relational databases', value: 'b' },
                { text: 'Cache rendered HTML fragments', value: 'c' },
                { text: 'Store uploaded files on disk', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Configure provider + embeddingModel, then add/search text.'
            },
            {
                question: 'On this training build, VectorStore.search() expects result count as:',
                type: 'single',
                answers: [
                { text: 'topK (not maxResults)', value: 'a' },
                { text: 'maxResults only', value: 'b' },
                { text: 'pageSize on the config struct', value: 'c' },
                { text: 'limit in SQL only', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Adobe vector store examples use topK and optional minScore.'
            },
            {
                question: 'Why must you not name a VectorStore variable client?',
                type: 'single',
                answers: [
                { text: 'client is a reserved ColdFusion scope', value: 'a' },
                { text: 'It is a Java keyword only', value: 'b' },
                { text: 'It conflicts with the MCPClient variable name', value: 'c' },
                { text: 'It shadows the stored metadata key', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use vectorStoreClient or a similar name. Otherwise method calls fail in confusing ways.'
            },
            {
                question: 'DocumentService ingestion should prefer:',
                type: 'single',
                answers: [
                { text: 'docService.ingest(segments, vectorStore, { batchSize: ... })', value: 'a' },
                { text: 'Hand-rolled VectorStore.addAll as the primary Module 20 sample', value: 'b' },
                { text: 'Skipping split() entirely', value: 'c' },
                { text: 'Browser localStorage', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 20 owns DocumentService; Module 19 owns VectorStore API depth.'
            },
            {
                question: 'Metadata on stored chunks is useful for:',
                type: 'single',
                answers: [
                { text: 'Filtering search results (for example by topic)', value: 'a' },
                { text: 'Generating embeddings without a model', value: 'b' },
                { text: 'Choosing the distance metric', value: 'c' },
                { text: 'Reducing the vector dimension', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Pass filter structs in search to narrow by metadata fields.'
            },
            {
                question: 'simpleRAG().ask() is best described as:',
                type: 'single',
                answers: [
                { text: 'One-shot grounded Q&A after ingest', value: 'a' },
                { text: 'A VectorStore provider catalog', value: 'b' },
                { text: 'An MCP STDIO transport', value: 'c' },
                { text: 'A cfqueryparam wrapper', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use chat() for multi-turn; VectorStore providers are Module 19.'
            },
            {
                question: 'Embeddings represent text as:',
                type: 'single',
                answers: [
                { text: 'Numeric vectors for semantic similarity', value: 'a' },
                { text: 'JSON strings holding the original text', value: 'b' },
                { text: 'SQL primary keys only', value: 'c' },
                { text: 'Sparse keyword counts', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use the same embedding model for ingest and query.'
            }
        ]
    },
    20: {
        questions: [
            {
                question: 'documentService() is created with:',
                type: 'single',
                answers: [
                { text: 'documentService() with no factory config, so options go on each method', value: 'a' },
                { text: 'Only a global Application.cfc ORM setting', value: 'b' },
                { text: 'cfhtmltopdf', value: 'c' },
                { text: 'A datasource name', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Call load, split, transform, ingest on the instance Adobe returns.'
            },
            {
                question: 'A typical documentService pipeline is:',
                type: 'single',
                answers: [
                { text: 'load → split → ingest(segments, vectorStore)', value: 'a' },
                { text: 'ingest → chat → delete', value: 'b' },
                { text: 'cffile → cfmail', value: 'c' },
                { text: 'search → split → load', value: 'd' }
                ],
                correct: 'a',
                explanation: "ingest embeds segment text using the store's embeddingModel."
            },
            {
                question: 'ingestAsync() returns:',
                type: 'single',
                answers: [
                { text: 'A Future, so call .get() when you need the statistics result', value: 'a' },
                { text: 'The ingest statistics struct immediately', value: 'b' },
                { text: 'The number of segments ingested', value: 'c' },
                { text: 'A thread name string', value: 'd' }
                ],
                correct: 'a',
                explanation: 'future.get() still blocks the current request thread until done.'
            },
            {
                question: 'Word-based chunking is used to:',
                type: 'single',
                answers: [
                { text: 'Split long text into smaller segments for embedding/retrieval', value: 'a' },
                { text: 'Reduce the embedding dimension', value: 'b' },
                { text: 'Compress stored metadata', value: 'c' },
                { text: 'Cache provider responses', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Chunk size and overlap affect retrieval quality.'
            },
            {
                question: 'Batch addAll() into a vector store helps when:',
                type: 'single',
                answers: [
                { text: 'You have many chunks and want fewer round trips', value: 'a' },
                { text: 'You want to skip embeddings', value: 'b' },
                { text: 'You disable the AI package', value: 'c' },
                { text: 'You only have one sentence ever', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Process large corpora in batches and track progress.'
            },
            {
                question: 'documentService and agent() can share:',
                type: 'single',
                answers: [
                { text: 'The same VectorStore instance for ingest then retrieval', value: 'a' },
                { text: 'The same cfquery result always', value: 'b' },
                { text: 'Only the embedding model name', value: 'c' },
                { text: 'Only the chat memory window', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Ingest with documentService; query with agent retrievalAugmentor on that store.'
            },
            {
                question: 'load({ path, pattern }) reads:',
                type: 'single',
                answers: [
                { text: 'Files (and optionally URLs) into document structs with text/metadata', value: 'a' },
                { text: 'Only files already in the vector store', value: 'b' },
                { text: 'Only datasource tables', value: 'c' },
                { text: 'Only .txt files', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Then split those documents before ingest.'
            }
        ]
    },
    21: {
        questions: [
            {
                question: 'MCP stands for:',
                type: 'single',
                answers: [
                { text: 'Model Context Protocol', value: 'a' },
                { text: 'Mainframe Control Panel', value: 'b' },
                { text: 'Memory Cache Partition', value: 'c' },
                { text: 'Module Compile Pipeline', value: 'd' }
                ],
                correct: 'a',
                explanation: 'MCP standardizes how clients discover and call tools/resources/prompts.'
            },
            {
                question: 'MCPServer in ColdFusion is for when you:',
                type: 'single',
                answers: [
                { text: 'Expose CFC tools (and optional prompts/resources) to MCP clients', value: 'a' },
                { text: 'Only consume third-party APIs with cfhttp', value: 'b' },
                { text: 'Replace the web server', value: 'c' },
                { text: 'Proxy all cfhttp traffic', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Store the server in application scope and handle HTTP via handleRequest().'
            },
            {
                question: 'MCPClient is for when you:',
                type: 'single',
                answers: [
                { text: 'Call a remote or local MCP server (listTools, callTool, ...)', value: 'a' },
                { text: 'Generate embeddings locally', value: 'b' },
                { text: 'Register CFC tools on an Agent', value: 'c' },
                { text: 'Expose your CFC tools to other clients', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Configure transport (HTTP or STDIO) then discover and invoke tools.'
            },
            {
                question: 'A local HTTP MCP endpoint in this training typically:',
                type: 'single',
                answers: [
                { text: 'Delegates the request body to application.mcpServer.handleRequest()', value: 'a' },
                { text: 'Rewrites the request as a cfhttp call to the provider', value: 'b' },
                { text: 'Stores each request body in session scope', value: 'c' },
                { text: 'Creates a new MCPServer on every request', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Return JSON from handleRequest to the MCP client.'
            },
            {
                question: 'listTools() is used to:',
                type: 'single',
                answers: [
                { text: 'Discover which tools the MCP server currently exposes', value: 'a' },
                { text: 'List datasources on the server', value: 'b' },
                { text: 'Return the server log file', value: 'c' },
                { text: 'Delete vector collections', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Do not hardcode every remote capability. Ask the server.'
            },
            {
                question: 'STDIO transport is appropriate when:',
                type: 'single',
                answers: [
                { text: 'The MCP server is a local process (for example Node) on the same host', value: 'a' },
                { text: 'You only have a public HTTPS URL', value: 'b' },
                { text: 'The server is only reachable over HTTPS', value: 'c' },
                { text: 'You want to avoid running a local process', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Classroom samples prefer HTTP against mcp-endpoint.cfm.'
            },
            {
                question: 'Production MCP exposure should include:',
                type: 'single',
                answers: [
                { text: 'Authentication, least privilege, and rate limits', value: 'a' },
                { text: 'Anonymous access to every tool', value: 'b' },
                { text: 'Disabled TLS', value: 'c' },
                { text: 'No logging ever', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Treat MCP endpoints like any sensitive API.'
            }
        ]
    },
    22: {
        questions: [
            {
                question: 'A ColdFusion AI guardrail CFC must expose:',
                type: 'single',
                answers: [
                { text: '<code>public struct function validate(required string message)</code>', value: 'a' },
                { text: '<code>private void function run()</code>', value: 'b' },
                { text: '<code>remote query function execute()</code>', value: 'c' },
                { text: 'No method; a JSON file is sufficient', value: 'd' }
                ],
                correct: 'a',
                explanation: 'ColdFusion calls validate() before or after the LLM request, depending on input vs output registration.'
            },
            {
                question: 'Which guardrail result transforms a message and continues the pipeline?',
                type: 'single',
                answers: [
                { text: '<code>successWith</code> with the replacement in <code>repromptMessage</code>', value: 'a' },
                { text: '<code>failure</code> with the replacement in <code>message</code>', value: 'b' },
                { text: '<code>fatal</code> with an <code>allowed</code> key', value: 'c' },
                { text: '<code>success</code> with a <code>transformed</code> key', value: 'd' }
                ],
                correct: 'a',
                explanation: 'successWith continues using repromptMessage; failure/fatal block and throw.'
            },
            {
                question: 'Input guardrails run:',
                type: 'single',
                answers: [
                { text: 'On the user message before the LLM is called', value: 'a' },
                { text: 'Only after the LLM returns', value: 'b' },
                { text: 'Only in the ColdFusion Administrator', value: 'c' },
                { text: 'Only when using DocumentService', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Output guardrails run on the model response before the user sees it.'
            },
            {
                question: 'A fatal input guardrail result means:',
                type: 'single',
                answers: [
                { text: 'The chain stops immediately and the LLM is not called', value: 'a' },
                { text: 'The LLM always runs with the original prompt', value: 'b' },
                { text: 'Only logging happens', value: 'c' },
                { text: 'The vector store is wiped', value: 'd' }
                ],
                correct: 'a',
                explanation: 'fatal is for critical violations; failure finishes the chain then throws.'
            },
            {
                question: 'Register guardrails on Agent with:',
                type: 'single',
                answers: [
                { text: 'inputGuardrails / outputGuardrails arrays of absolute CFC paths', value: 'a' },
                { text: 'A single boolean useGuardrails flag only', value: 'b' },
                { text: 'cfqueryparam', value: 'c' },
                { text: 'Browser localStorage', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use expandPath() to absolute CFC paths. Prefer Agent(); cfhttp() is not a CFML function.'
            },
            {
                question: 'successWith is commonly used to:',
                type: 'single',
                answers: [
                { text: 'Redact or sanitize text (for example PII) then continue', value: 'a' },
                { text: 'Delete the Agent from application scope', value: 'b' },
                { text: 'Install the ai package', value: 'c' },
                { text: 'Disable MCP', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Place the cleaned text in repromptMessage.'
            },
            {
                question: 'Guardrails vs tool security:',
                type: 'single',
                answers: [
                { text: 'Guardrails govern prompts/responses; tools still must validate args and authorize users', value: 'a' },
                { text: 'Guardrails replace all tool authorization', value: 'b' },
                { text: 'Tools replace all guardrails', value: 'c' },
                { text: 'Neither is needed in production', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Module 22 owns policy CFCs; Module 17 owns tool privilege.'
            }
        ]
    },
    23: {
        questions: [
            {
                question: 'timeout on ChatModel config mainly:',
                type: 'single',
                answers: [
                { text: 'Limits how long you wait for the provider response', value: 'a' },
                { text: 'Sets session cookie age only', value: 'b' },
                { text: 'Sets the vector store dimension', value: 'c' },
                { text: 'Changes the HTTP listen port', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Pair with maxRetries/backoff so transient failures do not hang forever.'
            },
            {
                question: 'Token optimization can include:',
                type: 'single',
                answers: [
                { text: 'Shorter prompts, maxTokens caps, and cheaper models when quality allows', value: 'a' },
                { text: 'Sending entire databases every time', value: 'b' },
                { text: 'Disabling all monitoring', value: 'c' },
                { text: 'Removing try/catch', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Measure cost and quality; do not guess.'
            },
            {
                question: 'Wrapping ChatModel.chat in try/catch is useful to:',
                type: 'single',
                answers: [
                { text: 'Return a friendly message on provider/timeout failures', value: 'a' },
                { text: 'Hide all errors from logs forever', value: 'b' },
                { text: 'Disable the AI package', value: 'c' },
                { text: 'Bypass authorization', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Log the real error; show a safe message to users.'
            },
            {
                question: 'API keys for models and vector stores should be:',
                type: 'single',
                answers: [
                { text: 'Loaded from environment or a vault, never committed or logged in full', value: 'a' },
                { text: 'Pasted into public README files', value: 'b' },
                { text: 'Put in client-side JavaScript', value: 'c' },
                { text: 'Passed in the URL for easy testing', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Rotate keys if they ever leaked into source control.'
            },
            {
                question: 'PMT AI Services monitoring (Update 8+) can help you:',
                type: 'single',
                answers: [
                { text: 'See LLM, Agent, RAG, MCP, and vector store activity including traces', value: 'a' },
                { text: 'Replace unit tests entirely', value: 'b' },
                { text: 'Tune the JVM automatically', value: 'c' },
                { text: 'Disable authentication', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Enable it under PMT Settings → Monitoring → Advanced.'
            },
            {
                question: 'cacheSystemMessages / cacheTools (when supported) aim to:',
                type: 'single',
                answers: [
                { text: 'Reduce repeated payload overhead for system messages and tool defs', value: 'a' },
                { text: 'Cache vector search results', value: 'b' },
                { text: 'Replace Redis always', value: 'c' },
                { text: 'Skip provider rate limits', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Still use application-level caching carefully for identical prompts when safe.'
            },
            {
                question: 'Governance for AI features includes:',
                type: 'single',
                answers: [
                { text: 'Access control, retention, and audit of who called what', value: 'a' },
                { text: 'No policies', value: 'b' },
                { text: 'Public logging of all PII', value: 'c' },
                { text: 'Disabling backups', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Align AI usage with legal and enterprise policy.'
            }
        ]
    },
    24: {
        questions: [
            {
                question: 'Multi-model routing means:',
                type: 'single',
                answers: [
                { text: 'Choosing different models by task, cost, or latency', value: 'a' },
                { text: 'Always using the largest model for every call', value: 'b' },
                { text: 'Random selection with no metrics', value: 'c' },
                { text: 'Switching providers by editing every page', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Keep routing in one place (for example getModelForTask).'
            },
            {
                question: 'Local (Ollama) vs cloud models trade off:',
                type: 'single',
                answers: [
                { text: 'Privacy/control vs managed capability and ops burden', value: 'a' },
                { text: 'Nothing, because both run on your own hardware', value: 'b' },
                { text: 'Only response formatting', value: 'c' },
                { text: 'Only the embedding dimension', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use local when data must not leave your network.'
            },
            {
                question: 'Structured JSON output should be:',
                type: 'single',
                answers: [
                { text: 'Requested via responseFormat and validated (deserializeJSON + checks)', value: 'a' },
                { text: 'Trusted blindly for money movement', value: 'b' },
                { text: 'Ignored', value: 'c' },
                { text: 'Parsed with string functions and no validation', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Treat model output as untrusted until validated.'
            },
            {
                question: 'A simple CFML chain can look like:',
                type: 'single',
                answers: [
                { text: 'chat → use result in a second chat (or tool) step', value: 'a' },
                { text: 'One chat call with no follow-up', value: 'b' },
                { text: 'Re-creating the ChatModel between steps', value: 'c' },
                { text: 'Disabling the AI package', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Log each step with a correlation ID.'
            },
            {
                question: 'Hybrid RAG at the application level often:',
                type: 'single',
                answers: [
                { text: 'Merges vector hits with keyword/metadata signals', value: 'a' },
                { text: 'Re-embeds the whole corpus on every query', value: 'b' },
                { text: 'Drops metadata from stored chunks', value: 'c' },
                { text: 'Skips indexing', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Adobe notes native hybrid varies by store; app-level merge is a practical pattern.'
            },
            {
                question: 'Prompt engineering in CF can use:',
                type: 'single',
                answers: [
                { text: 'Clear systemMessage / instructions plus examples of desired output', value: 'a' },
                { text: 'Only the default persona', value: 'b' },
                { text: 'API keys in the prompt body', value: 'c' },
                { text: 'Disabling encodeForHTML everywhere', value: 'd' }
                ],
                correct: 'a',
                explanation: 'On this build prefer Agent.systemMessage for personas with string chat.'
            },
            {
                question: 'Enterprise AI governance strategies should:',
                type: 'single',
                answers: [
                { text: 'Define allow-lists for tools/models and audit usage', value: 'a' },
                { text: 'Give every user every tool', value: 'b' },
                { text: 'Disable all logging', value: 'c' },
                { text: 'Commit secrets to git', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Policy plus technical controls beat hope.'
            }
        ]
    },
    10: {
        questions: [
            {
                question: 'What is the primary Java persistence framework behind ColdFusion ORM?',
                type: 'single',
                answers: [
                    { text: 'Hibernate', value: 'a' },
                    { text: 'Entity Framework', value: 'b' },
                    { text: 'JPA only (no Hibernate)', value: 'c' },
                    { text: 'JDBC drivers without an ORM', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Adobe ColdFusion ORM is built on Hibernate. See Adobe Introduction to ColdFusion ORM.'
            },
            {
                question: 'Where do you typically enable ColdFusion ORM for an application?',
                type: 'single',
                answers: [
                    { text: 'Only in cfquery tags', value: 'a' },
                    { text: 'In Application.cfc (e.g. this.ormEnabled and ormsettings)', value: 'b' },
                    { text: 'Only in the ColdFusion Administrator for all sites', value: 'c' },
                    { text: 'In robots.txt', value: 'd' }
                ],
                correct: 'b',
                explanation: 'ORM is configured per application, commonly in Application.cfc. See Adobe configuring and using ORM.'
            },
            {
                question: 'A CFC mapped as a database entity is usually marked with:',
                type: 'single',
                answers: [
                    { text: 'persistent="true" (or component persistent in script)', value: 'a' },
                    { text: 'access=&quot;remote&quot; only', value: 'b' },
                    { text: 'format=&quot;html&quot;', value: 'c' },
                    { text: 'No attribute - ORM auto-detects all CFCs', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Entity CFCs are declared persistent per Adobe ORM component definition docs.'
            }
        ]
    },
    11: {
        questions: [
            {
                question: 'Which tag creates a parallel worker thread from a ColdFusion page?',
                type: 'single',
                answers: [
                    { text: 'cfthread', value: 'a' },
                    { text: 'cfschedule', value: 'b' },
                    { text: 'cffile', value: 'c' },
                    { text: 'cfajax', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Use <code>cfthread</code> with <code>action="run"</code> to start a worker thread. See Adobe cfthread and Using ColdFusion threads.'
            },
            {
                question: 'What does runAsync() return in ColdFusion?',
                type: 'single',
                answers: [
                    { text: 'A Future object', value: 'a' },
                    { text: 'A new HTTP request', value: 'b' },
                    { text: 'A database connection', value: 'c' },
                    { text: 'An Event Gateway ID', value: 'd' }
                ],
                correct: 'a',
                explanation: '<code>runAsync</code> returns a Future; call <code>get()</code> (and optional chaining per Adobe). See Adobe RunAsync and Asynchronous programming.'
            },
            {
                question: 'Event Gateways are primarily used to:',
                type: 'single',
                answers: [
                    { text: 'Handle asynchronous events from sources outside the normal HTTP request (e.g. SMS, sockets) using listener CFCs', value: 'a' },
                    { text: 'Replace all cfquery tags', value: 'b' },
                    { text: 'Compile CFML to Java bytecode manually', value: 'c' },
                    { text: 'Disable session management', value: 'd' }
                ],
                correct: 'a',
                explanation: 'Event Gateways connect ColdFusion to external event-driven sources; configure instances in the Administrator. See Adobe Using Event Gateways.'
            }
        ]
    }
};
