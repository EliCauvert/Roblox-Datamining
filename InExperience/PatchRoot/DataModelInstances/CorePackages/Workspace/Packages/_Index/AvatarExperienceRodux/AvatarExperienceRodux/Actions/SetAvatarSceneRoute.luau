-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local RoduxModule = require(Parent.Rodux)
local ArgCheckModule = require(Parent.ArgCheck)
local _ = require(Parent.AvatarExperienceNavigation)

return RoduxModule.makeActionCreator(script.Name, function(AvatarRoute)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(AvatarRoute, "table", "avatarRoute")
	
	return { avatarRoute = AvatarRoute }
end)