# TRViS testbed server

The TRViS reference network-sync server (`TRViS.ReferenceServer` from [kritansh20/trvis-testing](https://github.com/kritansh20/trvis-testing)), packaged as one Docker image for Render. The live-server UI tests in trvis-testing connect the Android app to it over `wss://` and drive it through its HTTP control API.

## Configuration (environment variables)

| Variable | Clean value | Effect |
| --- | --- | --- |
| `PORT` | set by Render | Listen port (HTTP + WebSocket on the same port). |
| `TRVIS_DIAGRAM_NAME` | `TRViS Testbed Diagram` | Seeds the current diagram the server sends on `RequestDiagramInfo`. Unset: no diagram is published. |
| `TRVIS_DIAGRAM_DESCRIPTION` | unset | Optional diagram description. |
| `TRVIS_SERVER_NAME` | unset (`TRViS Reference Server`) | Name sent in `ServerInfo`. |
| `TRVIS_CONTROL_TOKEN` | unset | When set, every `/control/*` call needs `?token=<value>`, otherwise `401`. |

## Run locally

```sh
docker build -t trvis-testbed-server .
docker run --rm -p 8080:8080 -e TRVIS_DIAGRAM_NAME="TRViS Testbed Diagram" trvis-testbed-server
curl http://localhost:8080/health
curl http://localhost:8080/control/diagrams
```

## Render

Docker web service built from this repo (free plan, Singapore), health check path `/health`. On the free plan the service sleeps after 15 minutes idle; the first request after that takes about a minute. The UI tests call `/health` before connecting, so a cold start does not fail them.
