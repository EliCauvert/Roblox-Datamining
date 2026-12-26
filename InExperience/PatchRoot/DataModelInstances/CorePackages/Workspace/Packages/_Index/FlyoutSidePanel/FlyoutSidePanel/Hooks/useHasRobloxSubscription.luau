-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck

return function()
	-- upvalues: FFlagEnableBlackbirdCheck (copy), UseSelectorFunction (copy)
	if FFlagEnableBlackbirdCheck then
		return UseSelectorFunction(function(p1): boolean
			local User = p1.Users[p1.LocalUserId]
			
			return if User then User.hasRobloxSubscription == true else false
		end)
	else
		return false
	end
end