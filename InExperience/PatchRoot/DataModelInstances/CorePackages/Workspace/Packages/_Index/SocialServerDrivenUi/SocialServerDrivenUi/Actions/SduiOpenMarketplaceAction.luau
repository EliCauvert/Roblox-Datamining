-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local _ = require(Parent.SduiCoreSystem)
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen

return function(_, _, p1, _)
	-- upvalues: AvatarScreen (copy)
	p1.dependencies.getNavigation().navigate(AvatarScreen.Catalog)
end