set -eu
{
  go version
  go list -mod=readonly -f '{{.ImportPath}} {{.Dir}}' github.com/inference-gateway/sdk ./server
  go list -mod=readonly -m github.com/inference-gateway/sdk github.com/oapi-codegen/runtime
  sha256sum /inputs/change.zip /tmp/commitkin-go-target/generated_types.go server/agent_streamable.go go.sum
  go list -mod=readonly -m all | wc -l
} >&2
