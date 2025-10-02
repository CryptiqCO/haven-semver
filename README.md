# haven-semver

Deterministic **semver ordering helpers** for Lua agents that gate prompts or migrations on version tuplesâ€”implemented without pulling in heavier dependency managers.

Supports strict `MAJOR.MINOR.PATCH` comparisons first, with incremental prerelease parsing hooks as needs grow.
