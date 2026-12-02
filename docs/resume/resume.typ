#import "template.typ": *

#show: resume.with(
  author: "Randy Xu 許淳荏",
  location: "Taipei, Taiwan",
  contacts: (
    "0960-711-677",
    link("mailto:randy970711@gmail.com", "randy970711@gmail.com"),
    link("https://github.com/randyxu0711", "github.com/randyxu0711"),
    link("https://www.linkedin.com/in/randy-xu0711", "linkedin.com/in/randy-xu0711"),
    link("https://randyxu0711.github.io", "randyxu0711.github.io"),
  ),
)

== Summary
AI engineer and full-stack developer. 2.5 years on Mail2000, an enterprise email platform with 10M+ licensed users. Building LLM applications since 2024, currently on Claude Code, with a focus on checking model output in code and tracking the cost of every call.

== Skills
- *Languages*: Python, TypeScript, JavaScript, C, C\#, Perl, SQL
- *AI / LLM*: Claude Code CLI, MCP, LLM pipelines, Structured output, Guardrails, LLM observability
- *Web & Backend*: FastAPI, React, REST API design, three.js / WebGL, Jekyll
- *Databases & Infrastructure*: PostgreSQL, SQLite, MongoDB, Docker, GitHub Actions, Linux, Git

== Work Experience

#job(title: "Software Engineer", company: "Openfind", location: "Taipei, Taiwan", dates: "Oct 2021 – Apr 2024")
- *Legacy system modernization*: Refactored 30+ legacy C CGI programs into shared libraries and built a REST API layer on top, so the web UI, mobile app and customer integrations share one backend.
- *Exchange migration*: Owned a C\# Windows client that syncs Outlook mail, contacts and calendars with Mail2000 over MAPI (Redemption library), used by 10,000+ end users at customers migrating off Exchange.
- *Two-factor authentication (2FA)*: Owned the login integration with a partner's authentication API, supporting OTP codes and push-notification approval.
- *High availability*: Owned the failover module, Perl scripts driving keepalived (VRRP), lsyncd file replication and MongoDB replica sets; the standby takes over within \~10 seconds.

== Projects

#proj("hyenovel", "randyxu0711/hyenovel", "Python, FastAPI, SQLite, React, TypeScript, MCP", "2026") \
Reading and discussion tool for literary short fiction, built on Claude Code.
- *Architecture*: FastAPI daemon with a 10-tool MCP server; each LLM call is a tool-less headless Claude Code process on the user's subscription; CLI-specific code sits in one runner module. SQLite holds all state; the React UI streams over SSE.
- *Guardrails*: Analysis and notes must pass JSON Schema and a three-tier verbatim-citation gate. Rejected output is retried in a fresh call with the errors attached; two failed retries pause the job without accepting it.
- *Isolation*: Observation, judgment and chat run in separate calls; the companion never sees note text.
- *Cost & reliability*: Dropped the CLI's `--json-schema` after one run spent 4 hidden turns and 130K output tokens. A per-call ledger logs failures, cancellations, gate rejections and crashes; jobs resume per step.
- *Product*: Memory suggestions backed by gated author quotes and saved only on confirmation, prior-session digests, Character Card V3 import/export, and an LLM-free version diff.
- *Testing*: 2,060 Python and 943 front-end tests; CI enforces 100% branch coverage on deterministic code.

#proj("wpSBOOT", "randyxu0711/wpSBOOT", "Python, FastAPI, PostgreSQL, Docker", "2019, rebuilt 2026")
- Web server for wpSBOOT, a phylogenetic bootstrap method published in _Bioinformatics_ (NCCU lab): runs MAFFT, MUSCLE, ClustalW and T-Coffee and concatenates their alignments into a Super-MSA.
- PostgreSQL job queue with `FOR UPDATE SKIP LOCKED` and worker heartbeats; input checks before any run, tool versions recorded per result for reproducibility, JSON API, Docker Compose behind Caddy HTTPS. 59 tests.

== Education

*National Chengchi University* | B.S. in Computer Science #h(1fr) 2016 – 2020
