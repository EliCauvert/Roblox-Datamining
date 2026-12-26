-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local UseKeybindsModule = require(Parent.Hooks.useKeybinds)
local TouchControlsEnumModule = require(Parent.Enums.TouchControlsEnum)
local TouchActionModule = require(Parent.Components.Touch.TouchAction)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local RobloxAppEnumsModule = require(Parent1.RobloxAppEnums)
local DisplayModule = require(Parent1.Display)
local ConstantsModule = require(Parent.Constants)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseDeviceOrientationFunction = RobloxAppHooksModule.useDeviceOrientation
local DeviceOrientationMode = RobloxAppEnumsModule.DeviceOrientationMode
local TouchHelpPageResponsiveUnits = game:DefineFastFlag("TouchHelpPageResponsiveUnits", false)

local function getTapOrRotate(BottomLeftTap, BottomLeftRotate, UseMemoResult) --[[ Line: 26 | Recovered 3 calls inlined by the compiler ]]
	assert(not (UseMemoResult[BottomLeftTap] and UseMemoResult[BottomLeftRotate]), "Cannot assign a position to both tap and rotate simultaneously.")
	
	return if UseMemoResult[BottomLeftTap] then BottomLeftTap elseif UseMemoResult[BottomLeftRotate] then BottomLeftRotate else nil
end

local MemoResult = ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), DeviceOrientationMode (copy), ReactModule (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	local Components = p1.components
	local IsOrientationMatch = p1.orientation == DeviceOrientationMode.Portrait
	
	local function createSideColumn(Center, LayoutOrder, TopComponent, BottomComponent)
		-- upvalues: ReactModule (upval), View (upval)
		return ReactModule.createElement(View, {
			tag = `align-x-{Center} auto-x col flex-y-between size-0-full`,
			LayoutOrder = LayoutOrder
		}, {
			topComponent = TopComponent,
			bottomComponent = BottomComponent
		})
	end
	
	local SideColumn = createSideColumn(if IsOrientationMatch then "center" else "left", 1, Components.topLeftComponent, Components.bottomLeftComponent)
	local SideColumn1 = createSideColumn(if IsOrientationMatch then "center" else "right", 3, Components.topRightComponent, Components.bottomRightComponent)
	
	if IsOrientationMatch then
		return ReactModule.createElement(View, { tag = "auto-y flex-x-between row size-full-0" }, {
			Inner = ReactModule.createElement(View, {
				tag = "col flex-y-fill padding-y-large padding-x-xxlarge size-full",
				LayoutOrder = 1
			}, {
				TopRow = ReactModule.createElement(View, { tag = "auto-y size-full-0", LayoutOrder = 1 }, {
					Columns = ReactModule.createElement(View, { tag = "auto-y flex-x-between row size-full-0" }, { LeftColumn = SideColumn, RightColumn = SideColumn1 }),
					Center = ReactModule.createElement(View, {
						tag = "auto-xy",
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5)
					}, { TopMid = Components.topMidComponent })
				}),
				BottomRow = ReactModule.createElement(View, { tag = "auto-y size-full-0", LayoutOrder = 2 }, {
					BottomMid = ReactModule.createElement(View, {
						tag = "align-x-center align-y-bottom auto-y padding-top-xxlarge row size-full-0",
						LayoutOrder = 4
					}, { bottomMid = Components.bottomMidComponent })
				})
			})
		})
	else
		return ReactModule.createElement(View, {
			tag = "auto-y flex-x-between row size-full-0",
			LayoutOrder = 1,
			padding = UDim2.fromOffset(UseTokensResult.Margin.Large, UseTokensResult.Margin.Small)
		}, {
			leftColumn = SideColumn,
			middleColumn = ReactModule.createElement(View, {
				tag = "align-x-center auto-x col flex-y-fill size-0-full",
				LayoutOrder = 2
			}, {
				topMidContainer = ReactModule.createElement(View, {
					tag = "align-y-center auto-x col size-0-full",
					LayoutOrder = 1
				}, { topMid = Components.topMidComponent }),
				bottomMidContainer = ReactModule.createElement(View, { tag = "align-y-bottom auto-xy col", LayoutOrder = 2 }, { bottomMid = Components.bottomMidComponent })
			}),
			rightColumn = SideColumn1
		})
	end
end)

return ReactModule.memo(function()
	-- upvalues: UseDeviceOrientationFunction (copy), UseKeybindsModule (copy), ReactModule (copy), UserGameSettings (copy), DisplayModule (copy), TouchControlsEnumModule (copy), TouchActionModule (copy), View (copy), MemoResult (copy), ConstantsModule (copy), TouchHelpPageResponsiveUnits (copy), getTapOrRotate (copy)
	local UseDeviceOrientationResult = UseDeviceOrientationFunction()
	local Controls = UseKeybindsModule().controls
	local UseStateResult, UseStateResult2 = ReactModule.useState(UserGameSettings.TouchMovementMode)
	local ViewportSize = DisplayModule.GetDisplayStore(false).getViewportSize(false)
	ReactModule.useEffect(function()
		-- upvalues: UserGameSettings (upval), UseStateResult2 (copy)
		local Connection = UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function()
			-- upvalues: UseStateResult2 (upval), UserGameSettings (upval)
			UseStateResult2(UserGameSettings.TouchMovementMode)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	local IsUseStateResultMatch = UseStateResult == Enum.TouchMovementMode.ClickToMove
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Controls (copy), IsUseStateResultMatch (copy)
		local Labels = {}
		
		if Controls == nil then
			return Labels
		end
		for _, Control in Controls do
			if Control.touchInput ~= nil then
				for _, Value in ipairs(if IsUseStateResultMatch then Control.touchInput.tapToMoveInput else Control.touchInput.thumbstickInput) do
					assert(Labels[Value] == nil, "A touch input position cannot have multiple actions.")
					Labels[Value] = Control.label
				end
			end
		end
		return Labels
	end, { Controls, UseStateResult })
	
	if Controls == nil then
		return nil
	else
		local TopMidTap = TouchControlsEnumModule.TopMidTap
		local TopMidRotate = TouchControlsEnumModule.TopMidRotate
		local TapOrRotate = getTapOrRotate(TopMidTap, TopMidRotate, UseMemoResult)
		local TopRightTap = TouchControlsEnumModule.TopRightTap
		local TopRightRotate = TouchControlsEnumModule.TopRightRotate
		local TapOrRotate1 = getTapOrRotate(TopRightTap, TopRightRotate, UseMemoResult)
		local BottomLeftTap = TouchControlsEnumModule.BottomLeftTap
		local BottomLeftRotate = TouchControlsEnumModule.BottomLeftRotate
		local TapOrRotate2 = getTapOrRotate(BottomLeftTap, BottomLeftRotate, UseMemoResult)
		local Element = ReactModule.createElement(MemoResult, {
			components = {
				topLeftComponent = UseMemoResult[TouchControlsEnumModule.TopLeft] and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 0,
					action = UseMemoResult[TouchControlsEnumModule.TopLeft],
					touchInput = TouchControlsEnumModule.TopLeft
				}) or ReactModule.createElement(View),
				bottomLeftComponent = TapOrRotate2 and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 1,
					action = TapOrRotate2 and UseMemoResult[TapOrRotate2],
					touchInput = TapOrRotate2
				}) or ReactModule.createElement(View),
				topMidComponent = TapOrRotate and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 1,
					action = TapOrRotate and UseMemoResult[TapOrRotate],
					touchInput = TapOrRotate
				}) or ReactModule.createElement(View),
				bottomMidComponent = UseMemoResult[TouchControlsEnumModule.BottomMid] and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 1,
					action = UseMemoResult[TouchControlsEnumModule.BottomMid],
					touchInput = TouchControlsEnumModule.BottomMid
				}) or ReactModule.createElement(View),
				topRightComponent = TapOrRotate1 and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 1,
					action = TapOrRotate1 and UseMemoResult[TapOrRotate1],
					touchInput = TapOrRotate1
				}) or ReactModule.createElement(View),
				bottomRightComponent = UseMemoResult[TouchControlsEnumModule.BottomRight] and ReactModule.createElement(TouchActionModule, {
					layoutOrder = 2,
					action = UseMemoResult[TouchControlsEnumModule.BottomRight],
					touchInput = TouchControlsEnumModule.BottomRight
				}) or ReactModule.createElement(View)
			},
			orientation = UseDeviceOrientationResult
		})
		local SmallScreenOffset = if ViewportSize.X < ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X or ViewportSize.Y < ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_Y then ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_OFFSET else ConstantsModule.HELP_PAGE.TOUCH_OFFSETS.BIG_SCREEN_OFFSET
		
		return ReactModule.createElement(View, {
			ClipsDescendants = true,
			Size = if TouchHelpPageResponsiveUnits then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, ViewportSize.Y - SmallScreenOffset)
		}, { pageComponent = Element })
	end
end)