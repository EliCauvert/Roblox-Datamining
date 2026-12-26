-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local InterventionPlacementModule = require(InterventionShared.Contexts.InterventionPlacement)
local ReactModule = require(Parent.React)

return function()
	-- upvalues: ReactModule (copy), InterventionPlacementModule (copy)
	return ReactModule.useContext(InterventionPlacementModule)
end