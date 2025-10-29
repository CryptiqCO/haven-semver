# haven-semver

Deterministic **semver ordering helpers** for Lua agents that gate prompts or migrations on version tuplesâ€”implemented without bundling heavier dependency managers.

Supports strict `MAJOR.MINOR.PATCH` comparisons first, with incremental prerelease parsing hooks as needs grow.

## Usage

```lua
local haven = require("haven")
assert(haven.compare("1.2.3", "1.2.10") == -1)
```

## Safety

Stick to ASCII prerelease tokensâ€”unicode collation surprises agents quickly.

Prerelease semantics intentionally mirror semver.orgâ€™s ordering hints without pulling ICU-style sorts.


Follow semver.org guidance when extending parsers beyond ASCII prerelease tokens.

Run `lua tests/check.lua` from the repository root when validating ordering tweaks.
