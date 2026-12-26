-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local RecentActivityInspectAndBuyViewModule = require(script.Parent.RecentActivityInspectAndBuyView)
local UseRecentActivityInspectAndBuyViewModelModule = require(script.Parent.useRecentActivityInspectAndBuyViewModel)
local T = {}

return function()
	-- upvalues: UseNavigationFunction (copy), ReactModule (copy), T (copy), UseRecentActivityInspectAndBuyViewModelModule (copy), RecentActivityInspectAndBuyViewModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseRecentActivityInspectAndBuyViewModelModuleResult = UseRecentActivityInspectAndBuyViewModelModule({
		assetIds = UseNavigationResult.getParam("assetIds") or T,
		onClose = ReactModule.useCallback(function()
			-- upvalues: UseNavigationResult (copy)
			UseNavigationResult.goBack()
		end, { UseNavigationResult })
	})
	
	return ReactModule.createElement(RecentActivityInspectAndBuyViewModule, UseRecentActivityInspectAndBuyViewModelModuleResult)
end