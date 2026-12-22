local _ = script:FindFirstAncestor("RobloxAppHost").Parent
local DebugModule = require(script.Generated.Debug)
local Copy = table.clone((require(script.Generated.Rollout)))

for i, value in require(script.Generated.Config) do
	Copy[i] = value
end
for i1, value1 in DebugModule do
	Copy[i1] = value1
end
return table.freeze(Copy)