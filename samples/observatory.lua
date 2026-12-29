-- Collect the names of visible stars.
local function visible(stars, limit)
  local names = {}
  for _, star in ipairs(stars) do
    if star.magnitude <= limit then
      table.insert(names, star.name)
    end
  end
  return names
end

local stars = {
  { name = "Sirius", magnitude = -1.46 },
  { name = "Vega", magnitude = 0.03 },
  { name = "Polaris", magnitude = 1.98 },
}

print(table.concat(visible(stars, 1.0), ", "))
