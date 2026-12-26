-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagEnablePioneerLandingPageLayout = require(script:FindFirstAncestor("PioneerUtils").Parent.SharedFlags).FFlagEnablePioneerLandingPageLayout
local IsPioneerLaunchModule = require(script.Parent.isPioneerLaunch)

return function()
	-- upvalues: FFlagEnablePioneerLandingPageLayout (copy), IsPioneerLaunchModule (copy)
	return FFlagEnablePioneerLandingPageLayout and IsPioneerLaunchModule()
end