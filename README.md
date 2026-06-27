# chrome-devtools-mcp-ocarina

Synthetic health checks for a web page, written as YAML and run against a real headless Chrome through the [MCP](https://modelcontextprotocol.io) server, with no LLM. Load a page, fail on any console error or any failed request, assert the page rendered.

This drives Google's official [chrome-devtools-mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp) with [Ocarina](https://github.com/msradam/ocarina). A rondo is a declarative health spec you can commit and run in CI.

## A health spec you can commit

The rondo reads a real headless Chrome through its own DevTools surface: the rendered page, the full console, every network request. It asserts on them directly. Load the page, fail on a console error, fail on a 4xx or 5xx, confirm the title rendered. The whole file is the spec, and the spec is the test. Point it at any URL with `-e`, drop it in CI, and keep it in the repo next to the thing it guards.

## Prerequisites

- [Ocarina](https://github.com/msradam/ocarina): `go install github.com/msradam/ocarina@latest`
- Node.js (for `npx`). `npx` fetches the Chrome DevTools MCP server and a headless Chrome on first run.

## Run

```bash
git clone https://github.com/msradam/chrome-devtools-mcp-ocarina
cd chrome-devtools-mcp-ocarina
ocarina play rondos/health-check.yaml
```

Point it at your own site with `-e`:

```bash
ocarina play rondos/health-check.yaml -e url=https://your-site.example
```

Or use the Makefile: `make smoke`, `make health`, `make test`.

## What each rondo does

| Rondo | What it checks |
|---|---|
| `rondos/smoke.yaml` | Chrome is reachable and loads a page. |
| `rondos/health-check.yaml` | The page loads, the console has no errors, no request returned 4xx or 5xx, and the page rendered its title. |

## Make it fail

Point the check at a page that returns an error and watch it fail and exit non-zero:

```bash
ocarina play rondos/health-check.yaml -e url=https://httpstat.us/500
```

## How it works

No model in the loop. Each step calls a Chrome DevTools tool (`navigate_page`, `list_console_messages`, `list_network_requests`, `evaluate_script`), and `expect` asserts on the result, including CEL rules like `!output.contains('[404]')`. See the [Ocarina docs](https://github.com/msradam/ocarina).

## License

MIT.
