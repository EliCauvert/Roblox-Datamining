-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local ReactModule = require(Parent.React)
local ArgCheckModule = require(Parent.ArgCheck)
local AvatarRouteContextModule = require(AvatarExperienceNavigation.AvatarRoute.Context.AvatarRouteContext)
local _ = require(AvatarExperienceNavigation.AvatarRoute.Types)

return function()
	-- upvalues: ReactModule (copy), AvatarRouteContextModule (copy), ArgCheckModule (copy)
	return ArgCheckModule.isNotNil(ReactModule.useContext(AvatarRouteContextModule), "AvatarRouteContext")
end