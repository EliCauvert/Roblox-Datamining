local Parent = script:FindFirstAncestor("DebugSettingsDev").Parent.Parent
local _ = Parent.DebugSettings
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		themeInstanceKey = ConstantGetterModule(0),
		onThemeMenuScroller = function(_) end,
		onThemeRef = function(_) end,
		scrollAwayInstanceKey = ConstantGetterModule(0),
		onScrollAwayMenuScroller = function(_) end,
		onScrollAwayRef = function(_) end,
		uiScaleInstanceKey = ConstantGetterModule(0),
		onUIScaleMenuScroller = function(_) end,
		onUIScaleRef = function(_) end,
		onTextSizeRef = function(_) end,
		onTextSizeDragStarted = function() end,
		onTextSizeDragEnded = function() end,
		uiScaleMaxHeight = ConstantGetterModule(320),
		themeMaxHeight = ConstantGetterModule(320),
		scrollAwayMaxHeight = ConstantGetterModule(320),
		themeItems = ConstantGetterModule({
			{ id = "Dark", text = "Dark" },
			{ id = "Light", text = "Light" }
		}),
		selectedTheme = ConstantGetterModule("Dark"),
		colorModeSegments = ConstantGetterModule({
			{ id = "Light", text = "Light" },
			{ id = "Dark", text = "Dark" },
			{ id = "System", text = "System" }
		}),
		colorModeChoice = ConstantGetterModule("System"),
		isImpressionsVisualizerEnabled = ConstantGetterModule(false),
		isRailExpandEnabled = ConstantGetterModule(false),
		isFloatingBarEnabled = ConstantGetterModule(false),
		isContainedEnabled = ConstantGetterModule(false),
		isLongNavNamesEnabled = ConstantGetterModule(false),
		isContentUnderInsetsEnabled = ConstantGetterModule(false),
		isNavBarAvailable = ConstantGetterModule(true),
		isPlusSubscriberOverride = ConstantGetterModule(false),
		isKidsAccountOverride = ConstantGetterModule(false),
		scrollAwayItems = ConstantGetterModule({
			{ id = "default", text = "Default" },
			{ id = "on", text = "On" },
			{ id = "off", text = "Off" }
		}),
		scrollAwayChoice = ConstantGetterModule("default"),
		isUIScaleAvailable = ConstantGetterModule(true),
		uiScaleModeSegments = ConstantGetterModule({
			{ id = "Auto", text = "Auto" },
			{ id = "Manual", text = "Manual" }
		}),
		uiScaleMode = ConstantGetterModule("Auto"),
		uiScaleItems = ConstantGetterModule({ { id = "1:100", text = "100%" } }),
		uiScaleSelectedId = ConstantGetterModule("1:100"),
		preferredTextSizeValue = ConstantGetterModule(0),
		onSelectTheme = function(_) end,
		onSelectUIScaleMode = function(_) end,
		onSelectUIScaleOption = function(_) end,
		onSelectColorMode = function(_) end,
		onSelectPreferredTextSize = function(_) end,
		onToggleImpressionsVisualizer = function(_) end,
		onToggleRailExpand = function(_) end,
		onToggleFloatingBar = function(_) end,
		onToggleContained = function(_) end,
		onToggleLongNavNames = function(_) end,
		onToggleContentUnderInsets = function(_) end,
		onSelectScrollAway = function(_) end,
		onTogglePlusSubscriber = function(_) end,
		onToggleKidsAccount = function(_) end
	}
end