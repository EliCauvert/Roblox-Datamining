-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local UseVerifiedBadgeFunction = require(Parent.UserProfiles).Hooks.useVerifiedBadge
local VerifiedBadgeModule = require(Parent.VerifiedBadges.VerifiedBadge)
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore

return ReactModule.memo(function(p1)
	-- upvalues: FFlagEnableVerifiedBadgeStore (copy), UseVerifiedBadgeFunction (copy), ReactModule (copy), VerifiedBadgeModule (copy)
	if if FFlagEnableVerifiedBadgeStore then UseVerifiedBadgeFunction(p1.player) else p1.player.HasVerifiedBadge then
		return ReactModule.createElement(VerifiedBadgeModule, { LayoutOrder = p1.layoutOrder })
	else
		return nil
	end
end)