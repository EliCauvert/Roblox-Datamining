-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local MakeActionCreatorFunction = require(CorePackages.Packages.Rodux).makeActionCreator
local _ = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

return MakeActionCreatorFunction(script.Name, function(p1)
	return { result = p1 or {} }
end)