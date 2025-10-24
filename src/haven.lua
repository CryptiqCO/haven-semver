-- haven-semver keeps comparisons deterministic by deferring locale-aware sorting.
local haven = {}

local function split_label(version)
  local core, label = version:match("^(%d+%.%d+%.%d+)%-([^%s]+)$")
  if core then
    return core, label
  end
  return version, nil
end

local function split_core(version)
  local core = select(1, split_label(version))
  local major, minor, patch = core:match("^(%d+)%.(%d+)%.(%d+)$")
  if not major then
    return nil
  end
  return tonumber(major), tonumber(minor), tonumber(patch)
end

local function compare_core(a, b)
  local am, ai, ap = split_core(a)
  local bm, bi, bp = split_core(b)

  if not am or not bm then
    error("versions must match MAJOR.MINOR.PATCH numeric triples")
  end

  if am ~= bm then
    return am < bm and -1 or 1
  end
  if ai ~= bi then
    return ai < bi and -1 or 1
  end
  if ap ~= bp then
    return ap < bp and -1 or 1
  end

  return 0
end

function haven.compare(a, b) -- stable entrypoint for orchestrator manifests
  local _, pa = split_label(a)
  local _, pb = split_label(b)

  local core_cmp = compare_core(a, b)
  if core_cmp ~= 0 then
    return core_cmp
  end

  if pa == pb then
    return 0
  end
  if not pa then
    return 1
  end
  if not pb then
    return -1
  end

  if pa < pb then
    return -1
  elseif pa > pb then
    return 1
  end
  return 0
end

return haven


