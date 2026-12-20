local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local InputTypesModule = require(Parent.Adaptivity.Input.inputTypes)
local IsFocusNavigationActiveModule = require(Parent.AppFocus.isFocusNavigationActive)
local DATADIALOG = require(Parent.AppShell.transientRoutes).DATA_DIALOG
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local SignalsModule = require(Parent.Signals)
local FocusAnalyticsModule = require(script.Parent.FocusAnalytics)
local list = {
	{ key = "moderationOverlay", name = "ModerationOverlay" },
	{ key = "centralOverlay", name = "CentralOverlay" },
	{ key = "contextualMenu", name = "ContextualMenu" },
	{ key = "popUp", name = "PopUp" },
	{ key = "peekView", name = "PeekView" },
	{ key = "routerView", name = "RouterView" },
	{ key = "subRouterView", name = "SubRouterView" },
	{ key = "globalNavBar", name = "GlobalNavBar" },
	{ key = "searchBar", name = "SearchBar" },
	{ key = "auxiliaryView", name = "AuxiliaryView" },
	{ key = "headerView", name = "HeaderView" }
}

local function _(p1)
	return {
		contextualMenu = p1.tethered,
		popUp = p1.transient,
		centralOverlay = if p1.dialog then p1.dialog.frame else nil,
		routerView = p1.page,
		globalNavBar = p1.navigationBar
	}
end

local _ = function(p1)
	-- upvalues: DATADIALOG (copy)
	return if p1.dialog == nil then nil elseif p1.dialog.route == DATADIALOG then "modal" else p1.dialog.route
end

local _ = function(Object)
	return if Object then Object:GetFullName() else "nil"
end

return function(p1)
	-- upvalues: FocusAnalyticsModule (copy), DATADIALOG (copy), list (copy), SignalsModule (copy), IsFocusNavigationActiveModule (copy), GetRuntimeHostFunction (copy), InputTypesModule (copy), SessionsModule (copy)
	local Manager = p1.manager
	local InputStore = p1.inputStore
	local UserInputService = game:GetService("UserInputService")
	local OnAutoFocusFailureResult = Manager.onAutoFocusFailure(function(p2)
		-- upvalues: FocusAnalyticsModule (upval), p1 (copy), DATADIALOG (upval), list (upval)
		FocusAnalyticsModule.logAutoFocusFailureCounter(if #p2.targets == 0 then "NoFocusTargets" else "FocusingTargetFailed")
		local OpenSurfacesResult = p1.openSurfaces()
		local SelectedCoreObject = p2.selectedCoreObject
		local FullName = if SelectedCoreObject then SelectedCoreObject:GetFullName() else "nil"
		local SelectedObject = p2.selectedObject
		local FullName1 = if SelectedObject then SelectedObject:GetFullName() else "nil"
		local FocusedGuiObject = p2.focusedGuiObject
		local FullNames = {
			SelectedCoreObject = FullName,
			SelectedObject = FullName1,
			FocusedGuiObject = if FocusedGuiObject then FocusedGuiObject:GetFullName() else "nil",
			OverlayType = if OpenSurfacesResult.dialog == nil then nil elseif OpenSurfacesResult.dialog.route == DATADIALOG then "modal" else OpenSurfacesResult.dialog.route,
			PrevRoute = OpenSurfacesResult.previousRoute,
			CurrentRoute = OpenSurfacesResult.currentRoute
		}
		
		for i, target in p2.targets do
			FullNames[`PrevFocusTarget{i}`] = if target then target:GetFullName() else "nil"
			FullNames[`FocusTarget{i}`] = if target then target:GetFullName() else "nil"
		end
		local config = {
			contextualMenu = OpenSurfacesResult.tethered,
			popUp = OpenSurfacesResult.transient,
			centralOverlay = if OpenSurfacesResult.dialog then OpenSurfacesResult.dialog.frame else nil,
			routerView = OpenSurfacesResult.page,
			globalNavBar = OpenSurfacesResult.navigationBar
		}
		
		for _, value in list do
			local Entry = config[value.key]
			
			if Entry ~= nil then
				FullNames.FocusPriority = FullNames.FocusPriority or value.name
				FullNames[`FocusSurface_{string.upper((string.sub(value.key, 1, 1)))}{string.sub(value.key, 2)}`] = if Entry then Entry:GetFullName() else "nil"
			end
		end
		FocusAnalyticsModule.logAutoFocusFailureEvent(FullNames)
	end)
	local OnAutoFocusRecoveryResult = Manager.onAutoFocusRecovery(function()
		-- upvalues: FocusAnalyticsModule (upval)
		FocusAnalyticsModule.logAutoFocusRecoveryCounter()
	end)
	local GetLastInputMethodFunction = InputStore.getLastInputMethod
	
	local function _(p3)
		-- upvalues: UserInputService (copy)
		return if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then "Gamepad" elseif p3 == "None" then nil else p3
	end
	
	local Flag = false
	local Config = nil
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: InputStore (copy), GetLastInputMethodFunction (copy), p1 (copy), Manager (copy), Flag (ref), FocusAnalyticsModule (upval), IsFocusNavigationActiveModule (upval), UserInputService (copy), Config (ref), GetRuntimeHostFunction (upval)
		local LastInputMode = InputStore.getLastInputMode(p3)
		local LastInputMethod = GetLastInputMethodFunction(p3)
		local CurrentPageResult = p1.currentPage(p3)
		local HasSelection = Manager.getSelection(p3) ~= nil
		
		if not Flag and LastInputMode == "Focus" and LastInputMethod == "Keyboard" then
			Flag = true
			FocusAnalyticsModule.logKeyboardFocusModeEntered()
		end
		local FocusTriggerKey = InputStore.getFocusTriggerKey(p3)
		local IsFocusNavigationActiveModule1 = IsFocusNavigationActiveModule(InputStore, HasSelection, p3)
		local Gamepad = if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then "Gamepad" elseif LastInputMethod == "None" then nil else LastInputMethod
		local Config1 = nil
		
		if IsFocusNavigationActiveModule1 and Config == nil then
			local FocusTriggerKey1 = if Gamepad == "Keyboard" then FocusTriggerKey else nil
			Config = {
				inputType = Gamepad,
				startSec = GetRuntimeHostFunction().clock.now(),
				triggerKey = FocusTriggerKey1
			}
			Config1 = {
				entry = "enter",
				input_type = Gamepad,
				page = CurrentPageResult,
				keyboard_navigation_trigger = if FocusTriggerKey1 == nil then nil else FocusTriggerKey1.Name
			}
		elseif not IsFocusNavigationActiveModule1 and Config ~= nil then
			local Config2 = Config
			Config = nil
			Config1 = {
				entry = "exit",
				input_type = Gamepad,
				page = CurrentPageResult,
				keyboard_navigation_trigger = if Config2.triggerKey == nil then nil else Config2.triggerKey.Name,
				keyboard_navigation_duration = if Config2.inputType == "Keyboard" then math.floor((GetRuntimeHostFunction().clock.now() - Config2.startSec) * 1000) else nil
			}
		end
		if Config1 ~= nil then
			FocusAnalyticsModule.logFocusNavToggled(Config1)
		end
	end)
	
	local function logShortcutToggled(EventName, KeyCode, UserInputType)
		-- upvalues: IsFocusNavigationActiveModule (upval), InputStore (copy), FocusAnalyticsModule (upval), p1 (copy), InputTypesModule (upval)
		if IsFocusNavigationActiveModule(InputStore, true, false) then
			FocusAnalyticsModule.logFocusNavShortcutToggle({
				btn = if KeyCode then KeyCode.Name else "Unknown",
				action = EventName,
				page = p1.currentPage(false),
				input_type = if UserInputType then InputTypesModule.methodOf(UserInputType) else nil
			})
			
			return
		end
	end
	
	local OnHoldCompletedResult = Manager.onHoldCompleted(function(p3)
		-- upvalues: logShortcutToggled (copy)
		logShortcutToggled(p3.eventName, p3.keyCode, p3.userInputType)
	end)
	local Flag1 = false
	local Effect1 = SignalsModule.createEffect(function(p3)
		-- upvalues: Manager (copy), Flag1 (ref), SessionsModule (upval), GetLastInputMethodFunction (copy)
		if Manager.getSelection(p3) ~= nil and not Flag1 then
			Flag1 = true
			SessionsModule.focusNavigation.set(nil, GetLastInputMethodFunction(false))
		end
	end)
	local OnPointerDismissedResult = Manager.onPointerDismissed(function()
		-- upvalues: Flag1 (ref), SessionsModule (upval)
		if Flag1 then
			Flag1 = false
			SessionsModule.focusNavigation.remove()
		end
	end)
	local SubscribeResult = Manager.service.eventDispatched:subscribe(function(p3)
		-- upvalues: logShortcutToggled (copy)
		if p3 == nil or p3.synthetic then return end
		local EventData = p3.eventData
		
		if EventData ~= nil and EventData.UserInputState == Enum.UserInputState.Begin and string.find(p3.eventName, "^HoldTo") == nil then
			logShortcutToggled(p3.eventName, EventData.KeyCode, EventData.UserInputType)
			
			return
		end
	end)
	
	return function()
		-- upvalues: OnAutoFocusFailureResult (copy), OnAutoFocusRecoveryResult (copy), Effect (copy), OnHoldCompletedResult (copy), Effect1 (copy), OnPointerDismissedResult (copy), SubscribeResult (copy)
		OnAutoFocusFailureResult()
		OnAutoFocusRecoveryResult()
		Effect()
		OnHoldCompletedResult()
		Effect1()
		OnPointerDismissedResult()
		SubscribeResult:unsubscribe()
	end
end