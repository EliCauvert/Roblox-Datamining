-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local FFlagEnableTiltLoadingScreen = require(Parent.SharedFlags).FFlagEnableTiltLoadingScreen
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch

return function()
	-- upvalues: FFlagEnableTiltLoadingScreen (copy), IsPioneerLaunchFunction (copy)
	return FFlagEnableTiltLoadingScreen or IsPioneerLaunchFunction()
end