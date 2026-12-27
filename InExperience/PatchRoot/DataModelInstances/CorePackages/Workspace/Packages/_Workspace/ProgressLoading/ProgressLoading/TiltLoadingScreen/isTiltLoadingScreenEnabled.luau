local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local FFlagEnableTiltLoadingScreen = require(Parent.SharedFlags).FFlagEnableTiltLoadingScreen
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch

return function()
	-- upvalues: FFlagEnableTiltLoadingScreen (copy), IsPioneerLaunchFunction (copy)
	return FFlagEnableTiltLoadingScreen or IsPioneerLaunchFunction()
end