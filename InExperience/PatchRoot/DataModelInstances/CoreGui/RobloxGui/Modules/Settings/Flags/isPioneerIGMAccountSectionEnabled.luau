-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagEnablePioneerIGMAccountSectionModule = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local IsPioneerLaunch = require(game:GetService("CorePackages").Workspace.Packages.PioneerUtils).isPioneerLaunch

return function(p1)
	-- upvalues: FFlagEnablePioneerIGMAccountSectionModule (copy), IsPioneerLaunch (copy)
	return FFlagEnablePioneerIGMAccountSectionModule and (p1 or IsPioneerLaunch)()
end