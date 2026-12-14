# Inference Gateway ADK server compilation

[Commitkin](https://www.commitkin.com) runs the original ADK server tests against two packaged SDK revisions. This independent historical replay covers compilation of the ADK server. It does not run the CLI, use a live model service or establish any production impact.

## Source and configuration

* [ADK v0.34.2](https://github.com/inference-gateway/adk/tree/32d5cc0cbc82a22f9f05895e8d513482357aaf76) supplies the unmodified server, client and types directories and license. The server tree was still `49487361eddd2a7df2013d4e0ba339b3978bde46` at [the parent of the fix](https://github.com/inference-gateway/adk/tree/df8000465dac891abc8d4f15ba2f49b07287a685/server).
* [SDK #283](https://github.com/inference-gateway/sdk/pull/283) changed the streaming fields. [Demo base](https://github.com/commitkin/demo-inference-gateway-sdk/commit/b0c28e24a15bd3c68dd018996394a184546ce9a6) maps to `996dcd614cd96ff4199eaede2a6609f3b75962e1`. [Demo head](https://github.com/commitkin/demo-inference-gateway-sdk/commit/f9752d5b91ebfd86d4ebd4125a6a9dac30c0f1bc) maps to `ff2c8e7b6fa1747debde2748ae189e446ff378a1`, the parent of the v1.48.0 release commit. Both omit .github. The diff matches all eight upstream files.
* ADK's go.mod still requires SDK v1.43.1. Commitkin replaces that module with the extracted Go ZIP for each revision and checks its contents. Both SDK revisions require oapi-codegen/runtime v1.9.0, so the demo pins that indirect dependency and completes go.sum with `go mod download all` for offline tests.
* The generated workflow pins Go 1.27.5 on Linux amd64. The setup script records module selection, source and ZIP hashes, go.sum and the module count. Commitkin requires an executed test on the base and runs `go test ./server` with JSON output and a fresh test run.

[CLI #1902](https://github.com/inference-gateway/cli/pull/1902) describes why the CLI selected SDK v1.47.1. [ADK #444](https://github.com/inference-gateway/adk/pull/444) fixed the pointer handling. The separate build control applies just the four changed lines in server/agent_streamable.go. Compiling the test binary also requires the corresponding changes to five server test files from that fix. Both controls keep the candidate SDK ZIP and dependency graph fixed.
