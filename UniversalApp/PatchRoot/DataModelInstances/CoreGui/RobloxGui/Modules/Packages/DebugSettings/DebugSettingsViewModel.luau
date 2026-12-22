local Parent = script:FindFirstAncestor("DebugSettings").Parent
local CreateControlFocusModule = require(Parent.AppFocus.createControlFocus)
local CreateUIScaleOptionsModule = require(Parent.Adaptivity.Display.createUIScaleOptions)
local MenuMaxHeightModule = require(Parent.LayoutCore.menuMaxHeight)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local ShippedThemeNamesModule = require(Parent.AppThemeKeys.shippedThemeNames)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), Parent (copy), CreateControlFocusModule (copy), ShippedThemeNamesModule (copy), MenuMaxHeightModule (copy), CreateUIScaleOptionsModule (copy), SignalsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
	local GetResult1 = require(Parent.AppThemeKeys.Generated.StateStores.DrawnColorModeStateStore).get()
	local GetResult2 = require(Parent.Impressions.getVisualizerSwitch).get()
	local GetResult3 = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
	local GetResult4 = require(Parent.DesignTokens.SystemTheme).get()
	local UserGameSettings = UserSettings():GetService("UserGameSettings")
	local EnumItems = Enum.PreferredTextSize:GetEnumItems()
	local list = {
		{
			id = "Light",
			key = "LuaAppsNext.DebugSettings.ColorMode.Light"
		},
		{
			id = "Dark",
			key = "LuaAppsNext.DebugSettings.ColorMode.Dark"
		},
		{
			id = "System",
			key = "LuaAppsNext.DebugSettings.ColorMode.System"
		}
	}
	local list1 = {
		{
			id = "default",
			key = "LuaAppsNext.DebugSettings.ScrollAway.Default"
		},
		{
			id = "on",
			key = "LuaAppsNext.DebugSettings.ScrollAway.On"
		},
		{
			id = "off",
			key = "LuaAppsNext.DebugSettings.ScrollAway.Off"
		}
	}
	local ControlFocusModule = CreateControlFocusModule()
	local ControlFocusModule1 = CreateControlFocusModule()
	local ControlFocusModule2 = CreateControlFocusModule()
	local ControlFocusModule3 = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule.destroy)
	p1.scope.onDispose(ControlFocusModule1.destroy)
	p1.scope.onDispose(ControlFocusModule2.destroy)
	p1.scope.onDispose(ControlFocusModule3.destroy)
	local List = {}
	
	for _, Id in ShippedThemeNamesModule do
		table.insert(List, { id = Id, text = Id })
	end
	local MenuMaxHeightModuleResult = MenuMaxHeightModule(48, RuntimeHost.getDisplayStore())
	local UIScaleOptionsModule = CreateUIScaleOptionsModule(UserGameSettings)
	p1.whileAttached(function()
		-- upvalues: UIScaleOptionsModule (copy)
		return UIScaleOptionsModule.connect()
	end)
	
	return {
		themeInstanceKey = ControlFocusModule.instanceKey,
		onThemeMenuScroller = ControlFocusModule.onMenuScroller,
		onThemeRef = ControlFocusModule.onControlRef,
		scrollAwayInstanceKey = ControlFocusModule1.instanceKey,
		onScrollAwayMenuScroller = ControlFocusModule1.onMenuScroller,
		onScrollAwayRef = ControlFocusModule1.onControlRef,
		uiScaleInstanceKey = ControlFocusModule2.instanceKey,
		onUIScaleMenuScroller = ControlFocusModule2.onMenuScroller,
		onUIScaleRef = ControlFocusModule2.onControlRef,
		onTextSizeRef = ControlFocusModule3.onControlRef,
		onTextSizeDragStarted = ControlFocusModule3.onCaptureStarted,
		onTextSizeDragEnded = ControlFocusModule3.onCaptureEnded,
		themeMaxHeight = MenuMaxHeightModuleResult,
		scrollAwayMaxHeight = MenuMaxHeightModuleResult,
		uiScaleMaxHeight = MenuMaxHeightModuleResult,
		themeItems = function(_)
			-- upvalues: List (copy)
			return List
		end,
		selectedTheme = SignalsModule.createComputed(function(p2)
			-- upvalues: RuntimeHost (copy)
			return RuntimeHost.getTheme(p2).name
		end),
		colorModeSegments = SignalsModule.createComputed(function(p2)
			-- upvalues: Parent (upval), list (copy), GetResult4 (copy)
			local GetTextFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText
			local List = {}
			
			for _, value in list do
				if value.id ~= "System" or GetResult4.isAvailable() then
					table.insert(List, { id = value.id, text = GetTextFunction(value.key)(p2) })
				end
			end
			return List
		end),
		colorModeChoice = GetResult1.getDrawnChoice,
		isImpressionsVisualizerEnabled = GetResult2.getIsEnabled,
		isPlusSubscriberOverride = function(p3): boolean
			-- upvalues: GetResult (copy)
			return GetResult.getDebugPlusSubscriber(p3) == true
		end,
		isKidsAccountOverride = function(p3): boolean
			-- upvalues: GetResult (copy)
			return GetResult.getDebugKidsAccount(p3) == true
		end,
		isRailExpandEnabled = GetResult3.getIsRailExpandEnabled,
		isFloatingBarEnabled = GetResult3.getIsFloatingBarEnabled,
		isContainedEnabled = GetResult3.getIsContainedEnabled,
		isLongNavNamesEnabled = GetResult3.getIsLongNavNamesEnabled,
		isContentUnderInsetsEnabled = GetResult3.getIsContentUnderInsetsEnabled,
		isNavBarAvailable = GetResult3.getIsNavBarAvailable,
		scrollAwayItems = SignalsModule.createComputed(function(p3)
			-- upvalues: Parent (upval), list1 (copy)
			local GetTextFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText
			local List = {}
			
			for _, value in list1 do
				table.insert(List, { id = value.id, text = GetTextFunction(value.key)(p3) })
			end
			return List
		end),
		scrollAwayChoice = function(p4): string
			-- upvalues: GetResult3 (copy)
			local ScrollAwayOverride = GetResult3.getScrollAwayOverride(p4)
			
			return if ScrollAwayOverride == nil then "default" elseif ScrollAwayOverride then "on" else "off"
		end,
		preferredTextSizeValue = function(p4): number
			-- upvalues: RuntimeHost (copy)
			return RuntimeHost.getDisplayStore().getPreferredTextSize(p4).Value - 1
		end,
		isUIScaleAvailable = function(p4): boolean
			-- upvalues: UIScaleOptionsModule (copy)
			return UIScaleOptionsModule.getOptions(p4) ~= nil
		end,
		uiScaleModeSegments = SignalsModule.createComputed(function(p4)
			-- upvalues: Parent (upval)
			local GetTextFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText
			
			return {
				{
					id = "Auto",
					text = GetTextFunction("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto")(p4)
				},
				{
					id = "Manual",
					text = GetTextFunction("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual")(p4)
				}
			}
		end),
		uiScaleMode = function(p4): string
			-- upvalues: UIScaleOptionsModule (copy)
			local Options = UIScaleOptionsModule.getOptions(p4)
			
			return if Options == nil or Options.savedHundredths == 0 then "Auto" else "Manual"
		end,
		uiScaleItems = SignalsModule.createComputed(function(p4)
			-- upvalues: UIScaleOptionsModule (copy), Parent (upval)
			local Options = UIScaleOptionsModule.getOptions(p4)
			local List = {}
			
			if Options == nil then
				return List
			end
			local GetTextFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText
			
			for i, value in Options.values do
				local Text: string = `{value / 100}x`
				table.insert(List, {
					id = `{i}:{value}`,
					text = if i == Options.defaultIndex then GetTextFunction("Feature.Accessibility.UIScale.Default", { scale = Text })(p4) else Text,
					isDisabled = not Options.enabled[i]
				})
			end
			return List
		end),
		uiScaleSelectedId = function(p5)
			-- upvalues: UIScaleOptionsModule (copy)
			local Options = UIScaleOptionsModule.getOptions(p5)
			
			if Options == nil then
				return nil
			else
				local Value = Options.values[Options.selectedIndex]
				
				return if Value == nil then nil else `{Options.selectedIndex}:{Value}`
			end
		end,
		onSelectUIScaleMode = UIScaleOptionsModule.selectMode,
		onSelectUIScaleOption = UIScaleOptionsModule.selectOption,
		onSelectTheme = function(p5)
			-- upvalues: GetResult (copy)
			GetResult.setPreviewKey(p5)
		end,
		onSelectColorMode = GetResult1.chooseColorMode,
		onSelectPreferredTextSize = function(p5: number)
			-- upvalues: EnumItems (copy), UserGameSettings (copy)
			local EnumItem = EnumItems[p5 + 1]
			
			if EnumItem ~= nil then
				UserGameSettings.PreferredTextSize = EnumItem
			end
		end,
		onToggleImpressionsVisualizer = function(p5)
			-- upvalues: GetResult2 (copy)
			GetResult2.setIsEnabled(p5)
		end,
		onTogglePlusSubscriber = function(p5)
			-- upvalues: GetResult (copy)
			GetResult.setDebugPlusSubscriber(if p5 then true else nil)
		end,
		onToggleKidsAccount = function(p5)
			-- upvalues: GetResult (copy)
			GetResult.setDebugKidsAccount(if p5 then true else nil)
		end,
		onToggleRailExpand = GetResult3.setIsRailExpandEnabled,
		onToggleFloatingBar = GetResult3.setIsFloatingBarEnabled,
		onToggleContained = GetResult3.setIsContainedEnabled,
		onToggleLongNavNames = GetResult3.setIsLongNavNamesEnabled,
		onToggleContentUnderInsets = GetResult3.setIsContentUnderInsetsEnabled,
		onSelectScrollAway = function(p5)
			-- upvalues: GetResult3 (copy)
			GetResult3.setScrollAwayOverride(if p5 == "default" then nil else p5 == "on")
		end
	}
end