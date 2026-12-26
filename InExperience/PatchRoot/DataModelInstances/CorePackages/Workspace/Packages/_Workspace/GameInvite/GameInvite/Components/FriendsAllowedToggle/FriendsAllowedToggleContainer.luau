-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("GameInvite").Parent.React)
local FriendsAllowedToggleViewModule = require(script.Parent.FriendsAllowedToggleView)
local UseFriendsAllowedToggleViewModelModule = require(script.Parent.useFriendsAllowedToggleViewModel)

return function(p1)
	-- upvalues: UseFriendsAllowedToggleViewModelModule (copy), ReactModule (copy), FriendsAllowedToggleViewModule (copy)
	local UseFriendsAllowedToggleViewModelModuleResult = UseFriendsAllowedToggleViewModelModule(p1)
	
	if UseFriendsAllowedToggleViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(FriendsAllowedToggleViewModule, UseFriendsAllowedToggleViewModelModuleResult)
	end
end