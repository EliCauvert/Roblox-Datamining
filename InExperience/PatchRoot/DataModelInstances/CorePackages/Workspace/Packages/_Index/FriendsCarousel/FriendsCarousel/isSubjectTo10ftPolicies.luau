-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FriendCarouselHas10ftPolicies = game:DefineFastFlag("FriendCarouselHas10ftPolicies", false)
local IsTenFootInterfaceFunction = require(script:FindFirstAncestor("FriendsCarousel").Parent.AppCommonLib).isTenFootInterface

return function()
	-- upvalues: FriendCarouselHas10ftPolicies (copy), IsTenFootInterfaceFunction (copy)
	if FriendCarouselHas10ftPolicies then
		return IsTenFootInterfaceFunction()
	else
		return false
	end
end