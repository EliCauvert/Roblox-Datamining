-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UIBloxModule = require(Parent.UIBlox)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Icon = FoundationModule.Icon
local Image = FoundationModule.Image
local KeyLabel = UIBloxModule.App.Menu.KeyLabel
local KeyLabelUtilities = UIBloxModule.App.Menu.KeyLabelUtilities
local StateLayer = UIBloxModule.Core.Control.StateLayer
local Shortcut = UIBloxModule.App.Navigation.Shortcut
local IconWithHoldAnimationModule = require(script.Parent.IconWithHoldAnimation)
local FFlagShortcutBarPlatformGamepadIcons = require(AppShortcutBar.Flags).FFlagShortcutBarPlatformGamepadIcons
local ShortcutUseDispatchSyntheticEvent = game:DefineFastFlag("ShortcutUseDispatchSyntheticEvent", false)

local function getKeyLabelsWidth(Icon, p1): number --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: KeyLabelUtilities (copy)
	local NewKeyLabelWidth = 0
	
	for _, Value in Icon do
		NewKeyLabelWidth += KeyLabelUtilities.getKeyLabelWidth(Value, p1)
	end
	return NewKeyLabelWidth
end

local function useOnShortcutActivated(Item)
	-- upvalues: ShortcutUseDispatchSyntheticEvent (copy), ReactModule (copy), ReactFocusNavigationModule (copy)
	if ShortcutUseDispatchSyntheticEvent then
		local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
		local UseDispatchSyntheticEventResult = ReactFocusNavigationModule.useDispatchSyntheticEvent()
		
		return (ReactModule.useCallback(function()
			-- upvalues: Item (copy), UseDispatchSyntheticEventResult (copy), UseContextResult (copy)
			if Item.hasProgress then
				UseDispatchSyntheticEventResult(Item.eventName, UseContextResult.focusedGuiObject:getValue(), {
					immediateDispatch = true,
					UserInputState = Enum.UserInputState.Begin,
					KeyCode = Item.inputKeyCode,
					UserInputType = Enum.UserInputType.None
				})
			else
				UseDispatchSyntheticEventResult(Item.eventName, UseContextResult.focusedGuiObject:getValue(), {
					immediateDispatch = true,
					UserInputState = Enum.UserInputState.End,
					KeyCode = Item.inputKeyCode,
					UserInputType = Enum.UserInputType.None
				})
			end
		end, {
			Item.hasProgress,
			Item.eventName,
			Item.inputKeyCode,
			UseContextResult,
			UseDispatchSyntheticEventResult
		}))
	else
		local UseContextResult1 = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
		
		return (ReactModule.useMemo(function()
			-- upvalues: UseContextResult1 (copy), Item (copy)
			return function()
				-- upvalues: UseContextResult1 (upval), Item (upval)
				local Selection = UseContextResult1._engineInterface.getSelection()
				
				if not Selection then return end
				local Entry = UseContextResult1.activeEventMap:getValue()[Item.inputKeyCode]
				
				if Entry == Item.eventName then
					UseContextResult1._eventPropagationService:propagateEvent(Selection, Entry, {
						KeyCode = Item.inputKeyCode,
						UserInputState = Enum.UserInputState.Begin
					}, false)
					task.wait(0.1)
					UseContextResult1._eventPropagationService:propagateEvent(Selection, Entry, {
						KeyCode = Item.inputKeyCode,
						UserInputState = Enum.UserInputState.End
					}, false)
				end
			end
		end, { UseContextResult1, Item.inputKeyCode, Item.eventName }))
	end
end

function AppShortcut(p2)
	-- upvalues: UseStyleFunction (copy), UseTokensFunction (copy), KeyLabelUtilities (copy), ReactModule (copy), GetTextSizeFunction (copy), KeyLabel (copy), IconWithHoldAnimationModule (copy), FFlagShortcutBarPlatformGamepadIcons (copy), Image (copy), Icon (copy), useOnShortcutActivated (copy), Shortcut (copy), StateLayer (copy), getKeyLabelsWidth (copy)
	local LayoutOrder = p2.layoutOrder
	local Item = p2.item
	local UseStyleResult = UseStyleFunction()
	local UseTokensResult = UseTokensFunction()
	local IsTable = typeof(Item.icon) == "table"
	local SizeRatio = nil
	local SizeRatio1 = nil
	
	if Item.hasProgress then
		SizeRatio = UseTokensResult.Size.Size_1300 / 2
		SizeRatio1 = UseTokensResult.Size.Size_1300 / 2
	elseif IsTable then
		local UseStyleResultFont = UseStyleResult.Font
		SizeRatio = getKeyLabelsWidth(Item.icon, UseStyleResultFont)
		SizeRatio1 = UseTokensResult.Size.Size_900
	else
		SizeRatio = UseTokensResult.Size.Size_600
		SizeRatio1 = UseTokensResult.Size.Size_600
	end
	local UseMemoResult = ReactModule.useMemo(function(): UDim2
		-- upvalues: UseTokensResult (copy), GetTextSizeFunction (upval), Item (copy), SizeRatio (ref)
		local LabelMedium = UseTokensResult.Typography.LabelMedium
		
		return UDim2.new(0, SizeRatio + UseTokensResult.Gap.XSmall + GetTextSizeFunction(Item.text, math.floor(LabelMedium.FontSize), LabelMedium.Font, Vector2.new(math.huge, math.huge), { addTemporaryPadding = false }).X, 1, 0)
	end, { UseTokensResult, SizeRatio, Item.text })
	local UseMemoResult1 = ReactModule.useMemo(function(): UDim2
		-- upvalues: UseMemoResult (copy), UseTokensResult (copy)
		return UseMemoResult + UDim2.fromOffset(UseTokensResult.Size.Size_100 * 2, 0)
	end, { UseMemoResult, UseTokensResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: IsTable (copy), ReactModule (upval), Item (copy), KeyLabel (upval)
		if not IsTable then
			return nil
		end
		local Data = {
			ListLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center
			})
		}
		
		for LayoutOrder, KeyCode in Item.icon do
			Data["KeyLabel_" .. tostring(LayoutOrder)] = ReactModule.createElement(KeyLabel, {
				iconThemeKey = "IconEmphasis",
				LayoutOrder = LayoutOrder,
				keyCode = KeyCode
			})
		end
		return Data
	end, { IsTable, Item.icon, UseTokensResult })
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: Item (copy), ReactModule (upval), IconWithHoldAnimationModule (upval), SizeRatio (ref), SizeRatio1 (ref), UseTokensResult (copy), IsTable (copy), UseMemoResult2 (copy), FFlagShortcutBarPlatformGamepadIcons (upval), Image (upval), Icon (upval)
		if Item.hasProgress then
			return ReactModule.createElement(IconWithHoldAnimationModule, {
				layoutOrder = p3.layoutOrder,
				size = UDim2.fromOffset(SizeRatio, SizeRatio1),
				progress = Item.progress,
				icon = Item.icon,
				iconSize = UseTokensResult.Size.Size_900 / 2
			})
		else
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = p3.layoutOrder,
				Size = UDim2.fromOffset(SizeRatio, SizeRatio1)
			}, if IsTable then UseMemoResult2 elseif FFlagShortcutBarPlatformGamepadIcons and Item.isPlatformIcon then {
				Icon = ReactModule.createElement(Image, {
					tag = "size-full",
					Image = Item.icon,
					imageStyle = UseTokensResult.Color.Content.Default
				})
			} else {
				Icon = ReactModule.createElement(Icon, {
					name = Item.icon,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5)
				})
			})
		end
	end, {
		Item.hasProgress, Item.progress, Item.icon,
		if FFlagShortcutBarPlatformGamepadIcons then Item.isPlatformIcon else nil,
		if FFlagShortcutBarPlatformGamepadIcons then UseTokensResult else nil,
		SizeRatio, SizeRatio1, IsTable, UseMemoResult2, UseTokensResult.Size.Size_900
	})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = LayoutOrder,
		Size = UseMemoResult
	}, {
		ShortcutFrame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1)
		}, {
			Shortcut = ReactModule.createElement(Shortcut, {
				size = UDim2.fromScale(1, 1),
				automaticSize = Enum.AutomaticSize.None,
				iconLabelGap = UseTokensResult.Gap.XSmall,
				publicProps = Item,
				labelTextSize = UseTokensResult.Typography.LabelMedium.FontSize,
				labelColorStyle = UseTokensResult.Color.Label,
				labelFontStyle = UseTokensResult.Typography.LabelMedium,
				renderIcon = UseResult
			})
		}),
		StateLayer = ReactModule.createElement(StateLayer, {
			selectable = false,
			zIndex = 1,
			cornerRadius = UDim.new(0, UseTokensResult.Radius.Medium),
			size = UseMemoResult1,
			onActivated = useOnShortcutActivated(Item)
		})
	})
end

return ReactModule.memo(AppShortcut)