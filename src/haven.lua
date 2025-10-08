local haven = {}

local function split_core(version)
  local major, minor, patch = version:match("^(%d+)%.(%d+)%.(%d+)$")
  if not major then
    return nil
  end

  return tonumber(major), tonumber(minor), tonumber(patch)
end

function haven.compare(a, b)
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

return haven
