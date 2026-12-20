local DebugSettings = script:FindFirstAncestor("DebugSettings")
local Parent = DebugSettings.Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local MockReturnValueResult = Jest.fn().mockReturnValue(true)
local List = {}
local Flag = true
Jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: Flag (ref), MockReturnValueResult (copy), List (copy)
	return {
		get = function()
			-- upvalues: Flag (upval), MockReturnValueResult (upval), List (upval)
			return {
				isAvailable = function()
					-- upvalues: Flag (upval)
					return Flag
				end,
				systemTheme = function(): string
					return "systemDark"
				end,
				setTheme = MockReturnValueResult,
				onSetTheme = function(p1)
					-- upvalues: List (upval)
					table.insert(List, p1)
					
					return function() end
				end
			}
		end
	}
end)
local config = {
	connects = 0,
	disconnects = 0,
	setOptions = nil,
	writes = {},
	cleanup = function() end
}
Jest.mock(Parent.Adaptivity.Display.createUIScaleOptions, function()
	-- upvalues: Parent (copy), config (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), config (upval)
		local Signal, Signal2 = SignalsModule.createSignal({
			savedHundredths = 0,
			autoHundredths = 100,
			selectedIndex = 2,
			defaultIndex = 2,
			values = { 75, 100, 125 },
			enabled = { true, false, true }
		})
		config.setOptions = Signal2
		
		return {
			getOptions = Signal,
			connect = function()
				-- upvalues: config (upval)
				config.connects += 1
				
				return function()
					-- upvalues: config (upval)
					config.disconnects += 1
				end
			end,
			selectMode = function(p1)
				-- upvalues: config (upval)
				table.insert(config.writes, `mode:{p1}`)
			end,
			selectOption = function(p1)
				-- upvalues: config (upval)
				table.insert(config.writes, `option:{p1}`)
			end
		}
	end
end)
local DebugSettingsViewModelModule = require(DebugSettings.DebugSettingsViewModel)

local function testContext()
	-- upvalues: config (copy)
	return {
		scope = { onDispose = function() end },
		whileAttached = function(Callback)
			-- upvalues: config (upval)
			config.cleanup = Callback({})
		end
	}
end

local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Flag (ref)
	Flag = true
end)
DescribeFunction("DebugSettings ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), DebugSettingsViewModelModule (copy), testContext (copy), ExpectFunction (copy), MockReturnValueResult (copy), List (copy), Flag (ref), SetTestPreferredTextSizeModule (copy), DeliverSignalsModule (copy), config (copy)
	ItFunction("sets the preview key, the color mode and the visualizer switch", function()
		-- upvalues: Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval), MockReturnValueResult (upval), List (upval)
		Callback({})
		local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
		GetResult.setLaunchColorMode("Dark")
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.colorModeChoice(false)).toBe("Dark")
		ExpectFunction(#DebugSettingsViewModelModuleResult.themeItems(false)).toBe(#require(Parent.AppThemeKeys.shippedThemeNames))
		ExpectFunction(DebugSettingsViewModelModuleResult.themeItems(false)[1].id).toBe("Default")
		ExpectFunction(DebugSettingsViewModelModuleResult.isImpressionsVisualizerEnabled(false)).toBe(false)
		ExpectFunction(#DebugSettingsViewModelModuleResult.colorModeSegments(false)).toBe(3)
		DebugSettingsViewModelModuleResult.onSelectTheme("Classic")
		DebugSettingsViewModelModuleResult.onSelectColorMode("Light")
		DebugSettingsViewModelModuleResult.onToggleImpressionsVisualizer(true)
		ExpectFunction(GetResult.getPreviewKey(false)).toBe("Classic")
		ExpectFunction(MockReturnValueResult).toHaveBeenLastCalledWith("light")
		
		for _, call in MockReturnValueResult.mock.calls do
			for _, value in List do
				value(call[1])
			end
		end
		ExpectFunction(DebugSettingsViewModelModuleResult.colorModeChoice(false)).toBe("Light")
		ExpectFunction(DebugSettingsViewModelModuleResult.isImpressionsVisualizerEnabled(false)).toBe(true)
		DebugSettingsViewModelModuleResult.onSelectTheme(nil)
		ExpectFunction(GetResult.getPreviewKey(false)).toBe(nil)
	end)
	ItFunction("with no system theme, offers Light and Dark only and a pick draws at once", function()
		-- upvalues: Flag (upval), MockReturnValueResult (upval), Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Flag = false
		MockReturnValueResult.mockClear()
		Callback({})
		require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("dark")
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		local ColorModeSegmentsResult = DebugSettingsViewModelModuleResult.colorModeSegments(false)
		ExpectFunction(#ColorModeSegmentsResult).toBe(2)
		ExpectFunction(ColorModeSegmentsResult[1].id).toBe("Light")
		ExpectFunction(ColorModeSegmentsResult[2].id).toBe("Dark")
		ExpectFunction(DebugSettingsViewModelModuleResult.colorModeChoice(false)).toBe("Dark")
		DebugSettingsViewModelModuleResult.onSelectColorMode("Light")
		ExpectFunction(DebugSettingsViewModelModuleResult.colorModeChoice(false)).toBe("Light")
		ExpectFunction(MockReturnValueResult).never.toHaveBeenCalled()
	end)
	ItFunction("fakes a Plus subscriber and a kids account through the ThemeKeys overrides, and reads them back", function()
		-- upvalues: Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Callback({})
		local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.isPlusSubscriberOverride(false)).toBe(false)
		ExpectFunction(DebugSettingsViewModelModuleResult.isKidsAccountOverride(false)).toBe(false)
		DebugSettingsViewModelModuleResult.onTogglePlusSubscriber(true)
		DebugSettingsViewModelModuleResult.onToggleKidsAccount(true)
		ExpectFunction(GetResult.getDebugPlusSubscriber(false)).toBe(true)
		ExpectFunction(GetResult.getDebugKidsAccount(false)).toBe(true)
		ExpectFunction(DebugSettingsViewModelModuleResult.isPlusSubscriberOverride(false)).toBe(true)
		ExpectFunction(DebugSettingsViewModelModuleResult.isKidsAccountOverride(false)).toBe(true)
		DebugSettingsViewModelModuleResult.onTogglePlusSubscriber(false)
		DebugSettingsViewModelModuleResult.onToggleKidsAccount(false)
		ExpectFunction(GetResult.getDebugPlusSubscriber(false)).toBeNil()
		ExpectFunction(GetResult.getDebugKidsAccount(false)).toBeNil()
	end)
	ItFunction("sets the chrome experiments and reads the scroll-away choice back", function()
		-- upvalues: Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Callback({})
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.isRailExpandEnabled(false)).toBe(false)
		ExpectFunction(DebugSettingsViewModelModuleResult.isFloatingBarEnabled(false)).toBe(false)
		ExpectFunction(DebugSettingsViewModelModuleResult.isContainedEnabled(false)).toBe(GetResult.getIsContainedEnabled(false))
		ExpectFunction(DebugSettingsViewModelModuleResult.scrollAwayChoice(false)).toBe("default")
		ExpectFunction(#DebugSettingsViewModelModuleResult.scrollAwayItems(false)).toBe(3)
		DebugSettingsViewModelModuleResult.onToggleRailExpand(true)
		DebugSettingsViewModelModuleResult.onToggleFloatingBar(true)
		DebugSettingsViewModelModuleResult.onToggleContained(true)
		DebugSettingsViewModelModuleResult.onSelectScrollAway("off")
		ExpectFunction(GetResult.getIsRailExpandEnabled(false)).toBe(true)
		ExpectFunction(GetResult.getIsFloatingBarEnabled(false)).toBe(true)
		ExpectFunction(GetResult.getIsContainedEnabled(false)).toBe(true)
		ExpectFunction(GetResult.getScrollAwayOverride(false)).toBe(false)
		ExpectFunction(DebugSettingsViewModelModuleResult.scrollAwayChoice(false)).toBe("off")
		DebugSettingsViewModelModuleResult.onSelectScrollAway("on")
		ExpectFunction(GetResult.getScrollAwayOverride(false)).toBe(true)
		DebugSettingsViewModelModuleResult.onSelectScrollAway("default")
		ExpectFunction(GetResult.getScrollAwayOverride(false)).toBe(nil)
	end)
	ItFunction("sets Content under insets", function()
		-- upvalues: Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Callback({})
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.isContentUnderInsetsEnabled(false)).toBe(false)
		DebugSettingsViewModelModuleResult.onToggleContentUnderInsets(true)
		ExpectFunction(GetResult.getIsContentUnderInsetsEnabled(false)).toBe(true)
		ExpectFunction(DebugSettingsViewModelModuleResult.isContentUnderInsetsEnabled(false)).toBe(true)
	end)
	ItFunction("sets Long Nav Names, and reports whether the root has a nav bar", function()
		-- upvalues: Callback (upval), Parent (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Callback({})
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.isLongNavNamesEnabled(false)).toBe(false)
		DebugSettingsViewModelModuleResult.onToggleLongNavNames(true)
		ExpectFunction(GetResult.getIsLongNavNamesEnabled(false)).toBe(true)
		ExpectFunction(DebugSettingsViewModelModuleResult.isLongNavNamesEnabled(false)).toBe(true)
		ExpectFunction(DebugSettingsViewModelModuleResult.isNavBarAvailable(false)).toBe(true)
		GetResult.setIsNavBarAvailable(false)
		ExpectFunction(DebugSettingsViewModelModuleResult.isNavBarAvailable(false)).toBe(false)
	end)
	ItFunction("follows the engine's preferred text size and writes it from the slider value", function()
		-- upvalues: Callback (upval), SetTestPreferredTextSizeModule (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		Callback({})
		local UserGameSettings = UserSettings():GetService("UserGameSettings")
		local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(Enum.PreferredTextSize:GetEnumItems()[1])
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(DebugSettingsViewModelModuleResult.preferredTextSizeValue(false)).toBe(0)
		DebugSettingsViewModelModuleResult.onSelectPreferredTextSize(3)
		ExpectFunction(UserGameSettings.PreferredTextSize).toBe(Enum.PreferredTextSize:GetEnumItems()[4])
		task.wait()
		DeliverSignalsModule()
		ExpectFunction(DebugSettingsViewModelModuleResult.preferredTextSizeValue(false)).toBe(3)
		DebugSettingsViewModelModuleResult.onSelectPreferredTextSize(1)
		ExpectFunction(UserGameSettings.PreferredTextSize).toBe(Enum.PreferredTextSize:GetEnumItems()[2])
		task.wait()
		DeliverSignalsModule()
		ExpectFunction(DebugSettingsViewModelModuleResult.preferredTextSizeValue(false)).toBe(1)
		SetTestPreferredTextSizeModuleResult()
	end)
	ItFunction("shows the UI scale steps and mode from the engine's options, follows them while attached, and passes the picks on", function()
		-- upvalues: Callback (upval), config (upval), DebugSettingsViewModelModule (upval), testContext (upval), ExpectFunction (upval)
		Callback({})
		config.connects = 0
		config.disconnects = 0
		local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
		ExpectFunction(config.connects).toBe(1)
		ExpectFunction(DebugSettingsViewModelModuleResult.isUIScaleAvailable(false)).toBe(true)
		ExpectFunction(#DebugSettingsViewModelModuleResult.uiScaleModeSegments(false)).toBe(2)
		ExpectFunction(DebugSettingsViewModelModuleResult.uiScaleMode(false)).toBe("Auto")
		ExpectFunction(DebugSettingsViewModelModuleResult.uiScaleSelectedId(false)).toBe("2:100")
		local UiScaleItemsResult = DebugSettingsViewModelModuleResult.uiScaleItems(false)
		ExpectFunction(#UiScaleItemsResult).toBe(3)
		ExpectFunction(UiScaleItemsResult[1]).toEqual({ id = "1:75", text = "0.75x", isDisabled = false })
		ExpectFunction(UiScaleItemsResult[2].id).toBe("2:100")
		ExpectFunction(UiScaleItemsResult[2].isDisabled).toBe(true)
		ExpectFunction(UiScaleItemsResult[2].text).never.toBe("1x")
		config.setOptions({
			savedHundredths = 125,
			autoHundredths = 100,
			selectedIndex = 3,
			defaultIndex = 2,
			values = { 75, 100, 125 },
			enabled = { true, true, true }
		})
		ExpectFunction(DebugSettingsViewModelModuleResult.uiScaleMode(false)).toBe("Manual")
		ExpectFunction(DebugSettingsViewModelModuleResult.uiScaleSelectedId(false)).toBe("3:125")
		DebugSettingsViewModelModuleResult.onSelectUIScaleMode("Auto")
		DebugSettingsViewModelModuleResult.onSelectUIScaleOption("1:75")
		ExpectFunction(config.writes).toEqual({ "mode:Auto", "option:1:75" })
		config.cleanup()
		ExpectFunction(config.disconnects).toBe(1)
	end)
end)