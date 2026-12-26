-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local HelpPage = script:FindFirstAncestor("HelpPage")
local Parent = HelpPage.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local DisplayModule = require(Parent.Display)
local SignalsReactModule = require(Parent.SignalsReact)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local ConstantsModule = require(HelpPage.Constants)
local BindingConfigsModule = require(HelpPage.Configs.BindingConfigs)
local _ = require(HelpPage.Configs.ConfigTypes)
local UseKeybindsModule = require(HelpPage.Hooks.useKeybinds)
local _ = require(HelpPage.Components.Touch.TouchControlList)
local _ = require(script.Parent.CCLTouchHelpPageView)
local DeviceOrientationMode = RobloxAppEnumsModule.DeviceOrientationMode

local function createMockLayout(UseTokensResult, SmallButtonSize: number)
	local SmallButtonSizeRatio = SmallButtonSize / UseTokensResult.Size.Size_400
	local ScaledSize = UseTokensResult.Size.Size_700 * SmallButtonSizeRatio
	local Y = ScaledSize / math.sqrt2
	local X = SmallButtonSize * 20
	local _Vector2 = Vector2.new(X, X / 2.1621621621621623)
	local ScaledXSmall = UseTokensResult.Gap.XSmall * SmallButtonSizeRatio
	
	return {
		size = _Vector2,
		smallButtonSize = SmallButtonSize,
		centerButtonSize = SmallButtonSize * 1.625,
		inset = ScaledXSmall,
		cornerRadius = UseTokensResult.Radius.Large * SmallButtonSizeRatio,
		centerButtonPosition = _Vector2 - Vector2.new(ScaledXSmall, ScaledXSmall) - Vector2.new(UseTokensResult.Padding.XLarge * SmallButtonSizeRatio + SmallButtonSize / 2 + Y, UseTokensResult.Padding.Medium * SmallButtonSizeRatio + SmallButtonSize / 2 + Y),
		slotOffsets = {
			Vector2.new(-Y, -Y), Vector2.new(-Y, Y), Vector2.new(Y, -Y),
			Vector2.new(-ScaledSize, 0), Vector2.new(0, -ScaledSize), Vector2.new(Y, Y)
		},
		topPadding = UseTokensResult.Padding.Medium * SmallButtonSizeRatio,
		sidePadding = UseTokensResult.Padding.XLarge * SmallButtonSizeRatio,
		topGap = UseTokensResult.Gap.XSmall * SmallButtonSizeRatio
	}
end

local function createAbilityControl(Id, AbilityControl)
	-- upvalues: FoundationModule (copy)
	return {
		id = Id,
		label = if AbilityControl then AbilityControl.label else "InGame.HelpMenu.GenericAction",
		icon = FoundationModule.Enums.IconName.DiamondSimplified,
		assetId = if AbilityControl then AbilityControl.actionAssetId else nil,
		disabled = AbilityControl == nil or AbilityControl.disabled == true
	}
end

return function()
	-- upvalues: UseKeybindsModule (copy), FoundationModule (copy), RobloxAppHooksModule (copy), SignalsReactModule (copy), DisplayModule (copy), ReactModule (copy), ConstantsModule (copy), BindingConfigsModule (copy), createAbilityControl (copy), createMockLayout (copy), DeviceOrientationMode (copy)
	local UseKeybindsModuleResult = UseKeybindsModule()
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseDeviceOrientationResult = RobloxAppHooksModule.useDeviceOrientation()
	local UseSignalStateResult = SignalsReactModule.useSignalState(SignalsReactModule.useSignalState(DisplayModule.GetDisplayStore).getViewportSize)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.X)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.Y)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(Frame.AbsoluteSize.Y)
	end, {})
	local Controls = UseKeybindsModuleResult.controls or {}
	local LeftControls = {}
	
	for _, AbilityControl in ipairs({
		{
			id = "UseTool",
			icon = ConstantsModule.HELP_PAGE.TOUCH_ICONS.TAP
		},
		{
			id = "RotateCamera",
			icon = ConstantsModule.HELP_PAGE.TOUCH_ICONS.ROTATE
		},
		{
			id = "ZoomInOut",
			icon = ConstantsModule.HELP_PAGE.TOUCH_ICONS.ZOOM
		},
		{
			id = "Move",
			icon = ConstantsModule.HELP_PAGE.TOUCH_ICONS.ROTATE
		}
	}) do
		local Control = Controls[AbilityControl.id] or BindingConfigsModule.Controls[AbilityControl.id]
		
		if Control then
			table.insert(LeftControls, {
				id = AbilityControl.id,
				label = Control.label,
				icon = AbilityControl.icon,
				disabled = Control.disabled
			})
		end
	end
	local AbilityAction1 = createAbilityControl("AbilityAction1", Controls.AbilityAction1)
	local Slots = {}
	
	for i = 2, 7 do
		local Text = "AbilityAction" .. i
		table.insert(Slots, (createAbilityControl(Text, Controls[Text])))
	end
	local List = { AbilityAction1 }
	
	for _, Slot in ipairs(Slots) do
		table.insert(List, Slot)
	end
	table.insert(List, {
		id = "MoreActions",
		label = "InGame.HelpMenu.GenericAction",
		icon = FoundationModule.Enums.IconName.DiamondSimplified
	})
	local MockLayout = createMockLayout(UseTokensResult, UseTokensResult.Size.Size_500)
	local IsXBelow: boolean = UseDeviceOrientationResult == DeviceOrientationMode.Portrait and (UseSignalStateResult.X < ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X or UseSignalStateResult.Y < ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_Y)
	local UseStateResult4 = if IsXBelow then UseStateResult else math.max(0, UseStateResult * 0.5 - 2 * UseTokensResult.Gap.Large)
	local Y = UseStateResult4 / 2.1621621621621623
	local Largest = math.max(Y, UseStateResult1, UseStateResult3)
	local NewY = Y + UseTokensResult.Gap.Large
	
	return {
		abilitiesAvailable = UseKeybindsModuleResult.abilitiesAvailable == true,
		leftControls = LeftControls,
		rightControls = List,
		centerControl = AbilityAction1,
		slots = Slots,
		layout = {
			columnScale = 1,
			leftAnchor = if IsXBelow then Vector2.zero else Vector2.new(1, 0),
			leftPosition = if IsXBelow then UDim2.fromOffset(0, NewY) else UDim2.new(0.25, 0, 0, (Largest - UseStateResult1) / 2),
			rightAnchor = if IsXBelow then Vector2.new(1, 0) else Vector2.zero,
			rightPosition = if IsXBelow then UDim2.new(1, 0, 0, NewY) else UDim2.new(0.75, 0, 0, (Largest - UseStateResult3) / 2),
			columnWidth = if IsXBelow then 0.5 else 0.25,
			diagramSize = Vector2.new(UseStateResult4, Y),
			diagramOffsetY = if IsXBelow then 0 else (Largest - Y) / 2,
			topPadding = UDim.new(0, UseTokensResult.Padding.Small),
			bottomPadding = UDim.new(0, UseTokensResult.Padding.XXLarge)
		},
		onSizeChanged = UseResult,
		onLeftSizeChanged = UseResult1,
		onRightSizeChanged = UseResult2,
		mockLayout = MockLayout
	}
end