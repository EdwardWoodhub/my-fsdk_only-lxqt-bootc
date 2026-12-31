kind: manual

build-depends:
  - junctions/freedesktop-sdk.bst:components/go.bst
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

depends:
  - junctions/freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

config:
  build-commands:
    - test -f vendor/modules.txt && test -d vendor/gopkg.in/yaml.v2
    - |
      export HOME=/tmp
      export GOCACHE="%{build-root}/.gocache"
      export GOPATH="%{build-root}/.gopath"
      export CGO_ENABLED=0 GOPROXY=off GOSUMDB=off GOFLAGS=-mod=vendor
      go generate ./runtime
      go build -trimpath \
        -ldflags "-s -w -X github.com/zyedidia/micro/v2/internal/util.Version=2.0.15 -X github.com/zyedidia/micro/v2/internal/util.CommitHash=6a62575bcf -X 'github.com/zyedidia/micro/v2/internal/util.CompileDate=2026-12-31'" \
        -o micro ./cmd/micro
  install-commands:
    - install -Dm755 micro "%{install-root}%{bindir}/micro"

sources:
  - kind: git_repo
    url: https://github.com/zyedidia/micro.git
    ref: 6a62575bcfdf4965f187eedafceb3400316e612b
  - kind: tar
    url: https://github.com/EdwardWoodhub/my-fsdk_only-lxqt-bootc/releases/download/vendor-micro-v2.0.15/micro-v2.0.15-vendor.tar.gz
    ref: e92e63e4bc1baffb227a20fc549ef6c1f8cba7210d554de5397c179af86fa58c
    base-dir: '*'
    directory: vendor
