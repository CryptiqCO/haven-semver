package.path = "../src/?.lua;" .. package.path

local haven = require("haven")

local function assert_eq(label, actual, expected)
  if actual ~= expected then
    error(string.format("%s expected %s got %s", label, tostring(expected), tostring(actual)))
  end
end

assert_eq("lesser patch", haven.compare("1.0.0", "1.0.1"), -1)
assert_eq("greater minor", haven.compare("2.1.0", "2.0.9"), 1)
assert_eq("equal", haven.compare("3.4.5", "3.4.5"), 0)

print("haven-semver checks passed")

assert_eq("prerelease ordering", haven.compare("1.0.0-alpha", "1.0.0-beta"), -1)
assert_eq("release newer than prerelease", haven.compare("1.0.0", "1.0.0-rc1"), 1)

