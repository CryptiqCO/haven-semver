package = "haven-semver"
version = "0.1-1"
source = {
  url = "git+https://github.com/CryptiqCO/haven-semver.git",
  branch = "main",
}
description = {
  summary = "Deterministic semver comparisons for Lua agents.",
  license = "MIT",
}
build = {
  type = "builtin",
  modules = {
    haven = "src/haven.lua",
  },
}
