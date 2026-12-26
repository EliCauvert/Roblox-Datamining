-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local ReactModule = require(Parent.React)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local GetCurrentRouteStateFunction = require(Parent.Navigation).getCurrentRouteState
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local AppUserInputService = require(Parent.RoactServiceTags).AppUserInputService
local UiStatusBarTappedEventModule = require(UiShellEvents.Analytics.uiStatusBarTappedEvent)

return function(p1)
	-- upvalues: UseRoactServiceFunction (copy), AppEventIngestService (copy), AppUserInputService (copy), UseNavigationFunction (copy), GetCurrentRouteStateFunction (copy), ReactModule (copy), UiStatusBarTappedEventModule (copy)
	local UseRoactServiceResult = UseRoactServiceFunction(AppEventIngestService)
	local UseRoactServiceResult1 = UseRoactServiceFunction(AppUserInputService)
	local CurrentRouteState = GetCurrentRouteStateFunction((UseNavigationFunction())) or {}
	local p2 = p1 or (CurrentRouteState.name or "Unknown")
	ReactModule.useEffect(function()
		-- upvalues: UseRoactServiceResult1 (copy), UiStatusBarTappedEventModule (upval), UseRoactServiceResult (copy), p2 (copy)
		local StatusBarTappedConnection = UseRoactServiceResult1.StatusBarTapped:Connect(function()
			-- upvalues: UiStatusBarTappedEventModule (upval), UseRoactServiceResult (upval), p2 (upval)
			UiStatusBarTappedEventModule(UseRoactServiceResult, "StatusBar", { page = p2 })
		end)
		
		return function()
			-- upvalues: StatusBarTappedConnection (copy)
			StatusBarTappedConnection:Disconnect()
		end
	end, { UseRoactServiceResult, UseRoactServiceResult1, p2 })
end