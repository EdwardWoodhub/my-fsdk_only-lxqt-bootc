kind: filter

build-depends:
  - junctions/freedesktop-sdk.bst:components/openssh.bst

config:
  include:
    - vm-only
  include-orphans: false

public:
  bst:
    split-rules:
      runtime:
        - '/**'
