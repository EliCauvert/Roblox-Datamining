local ReactModule = require(script:FindFirstAncestor("GameInvite").Parent.React)
local FriendsAllowedToggleViewModule = require(script.Parent.FriendsAllowedToggleView)
local UseFriendsAllowedToggleViewModelModule = require(script.Parent.useFriendsAllowedToggleViewModel)

return function(p1)
	-- upvalues: UseFriendsAllowedToggleViewModelModule (copy), ReactModule (copy), FriendsAllowedToggleViewModule (copy)
	local UseFriendsAllowedToggleViewModelModuleResult = UseFriendsAllowedToggleViewModelModule(p1)
	
	return if UseFriendsAllowedToggleViewModelModuleResult == nil then nil else ReactModule.createElement(FriendsAllowedToggleViewModule, UseFriendsAllowedToggleViewModelModuleResult)
end