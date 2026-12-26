-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)
local MorphingRowIndicatorModule = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local GetLabelTransparencyModule = require(script.Parent.Parent.getLabelTransparency)
local JoinBindablesModule = require(Foundation.Utility.joinBindables)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function mapOffset(p1, p2, p3)
	return p1:map(function(p4): UDim2
		-- upvalues: p3 (copy), p2 (copy)
		local YOffset = if p3 == nil then 0 else p3(p4)
		
		return UDim2.fromOffset(p2(p4), YOffset)
	end)
end

return function(Frame)
	-- upvalues: UseTokensModule (copy), StatusIndicatorSizeModule (copy), ReactModule (copy), FlagsModule (copy), JoinBindablesModule (copy), GetLabelTransparencyModule (copy), ViewModule (copy), StateLayerAffordanceModule (copy), TextModule (copy), MorphingRowIndicatorModule (copy), BlendTransparenciesModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Size1000 = UseTokensModuleResult.Size.Size_1000
	local Size600 = UseTokensModuleResult.Size.Size_600
	local Size200 = UseTokensModuleResult.Size.Size_200
	local Size1400 = UseTokensModuleResult.Size.Size_1400
	local Size = if Frame.showCaption then Size1400 else Size1000
	local ScaledFontSize = UseTokensModuleResult.Typography.CaptionSmall.FontSize * UseTokensModuleResult.Typography.CaptionSmall.LineHeight
	local SizeRatio = (Size1000 - Size600) / 2
	local NewSizeRatio = SizeRatio + Size600 + UseTokensModuleResult.Size.Size_100
	local Value = Frame.indicator and Frame.indicator.value
	local HasValue = Value ~= nil
	local IsValueAbove: boolean = Value ~= nil and Value >= 10
	local Thicker: number = UseTokensModuleResult.Stroke.Thicker
	local Size50 = UseTokensModuleResult.Size.Size_50
	local Size400 = if HasValue then UseTokensModuleResult.Size.Size_400 else UseTokensModuleResult.Size.Size_200
	local Size500 = if HasValue then UseTokensModuleResult.Size.Size_500 else Size400
	local Large = if HasValue then StatusIndicatorSizeModule.Large else nil
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local YOffset = Size500 + Thicker * 2
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: YOffset (copy), UseBindingResult2 (copy)
		local X = Frame.AbsoluteSize.X
		local Y: number = Frame.AbsoluteSize.Y
		
		if YOffset > 0 and Y > 0 then
			X = X * YOffset / Y
		end
		UseBindingResult2(X)
	end, { UseBindingResult2, YOffset })
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), UseBindingResult2 (copy)
		if Frame.indicator == nil then
			UseBindingResult2(0)
		end
	end, { Frame.indicator, UseBindingResult2 })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (copy), Size1000 (copy), Frame (copy), NewSizeRatio (copy), ScaledFontSize (copy), Size200 (copy), ReactModule (upval), Size (copy), FlagsModule (upval), SizeRatio (copy), Size600 (copy)
		local Size300 = UseTokensModuleResult.Size.Size_300
		local Size100 = UseTokensModuleResult.Size.Size_100
		local NewSize = Size300 + Size100 + Size1000 / 2
		local NewNewSizeRatio = if Frame.showCaption then NewSizeRatio + ScaledFontSize + Size200 else Size1000
		local NewSizeDelta = NewSize - Size1000 / 2
		
		return ReactModule.joinBindings({
			railWidth = Frame.railWidth,
			progress = Frame.collapseProgress
		}):map(function(p1)
			-- upvalues: Size300 (copy), Size (upval), FlagsModule (upval), Frame (upval), NewSize (copy), Size100 (copy), NewSizeDelta (copy), SizeRatio (upval), Size600 (upval), Size200 (upval), Size1000 (copy), NewNewSizeRatio (copy)
			local RailWidth = p1.railWidth
			local Progress: number = p1.progress
			local RailWidthDelta = RailWidth - 2 * Size300
			local NewSize1 = Size + (1 - Progress) * (RailWidthDelta - Size)
			local Floored = if FlagsModule.FoundationNavigationRailPixelSnap then math.floor(if Frame.showCaption then (NewSize - Size / 2) * Progress + Size300 * (1 - Progress) else Size100 * Progress) elseif Frame.showCaption then (NewSize - Size / 2) * Progress + Size300 * (1 - Progress) else Size100 * Progress
			local NewSizeDeltaDelta = if FlagsModule.FoundationNavigationRailPixelSnap then (if Frame.showCaption then NewSizeDelta else Size100) - Floored elseif Frame.showCaption then NewSizeDelta - Floored else Size100 * (1 - Progress)
			
			return {
				progress = Progress,
				flowWidth = if Frame.showCaption then RailWidth else RailWidthDelta,
				boxWidth = NewSize1,
				boxLeft = Floored,
				height = Size1000 + Progress * (NewNewSizeRatio - Size1000),
				slotLeft = NewSizeDeltaDelta,
				glyphRight = NewSizeDeltaDelta + SizeRatio + Size600,
				trailingRight = NewSize1 - Size200
			}
		end)
	end, {
		Frame.railWidth, Frame.collapseProgress, Frame.showCaption,
		UseTokensModuleResult, Size1000, Size600, Size200, Size, ScaledFontSize,
		NewSizeRatio, SizeRatio
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), Size1000 (copy), JoinBindablesModule (upval), UseBindingResult (copy), Size200 (copy), Thicker (copy), GetLabelTransparencyModule (upval), NewSizeRatio (copy), HasValue (copy), Frame (copy), SizeRatio (copy), UseTokensModuleResult (copy), IsValueAbove (copy), Size50 (copy)
		local function getFlowWidth(p1)
			return p1.flowWidth
		end
		
		local function getHeight(p1)
			return p1.height
		end
		
		local MapResult = UseMemoResult:map(function(p1): UDim2
			-- upvalues: getHeight (copy), getFlowWidth (copy)
			local YOffset = if getHeight == nil then 0 else getHeight(p1)
			
			return UDim2.fromOffset(getFlowWidth(p1), YOffset)
		end)
		
		local function getBoxWidth(p1)
			return p1.boxWidth
		end
		
		local function getHeight1(p1)
			return p1.height
		end
		
		local MapResult1 = UseMemoResult:map(function(p1): UDim2
			-- upvalues: getHeight1 (copy), getBoxWidth (copy)
			local YOffset = if getHeight1 == nil then 0 else getHeight1(p1)
			
			return UDim2.fromOffset(getBoxWidth(p1), YOffset)
		end)
		
		local function getBoxLeft(p1)
			return p1.boxLeft
		end
		
		local v1 = nil
		local MapResult2 = UseMemoResult:map(function(p1): UDim2
			-- upvalues: v1 (copy), getBoxLeft (copy)
			local YOffset = if v1 == nil then 0 else v1(p1)
			
			return UDim2.fromOffset(getBoxLeft(p1), YOffset)
		end)
		
		local function getSlotLeft(p1)
			return p1.slotLeft
		end
		
		local v2 = nil
		local MapResult3 = UseMemoResult:map(function(p1): UDim2
			-- upvalues: v2 (copy), getSlotLeft (copy)
			local YOffset = if v2 == nil then 0 else v2(p1)
			
			return UDim2.fromOffset(getSlotLeft(p1), YOffset)
		end)
		
		local function v65(p1)
			-- upvalues: Size1000 (upval)
			return p1.slotLeft + Size1000
		end
		
		local v3 = nil
		local MapResult4 = UseMemoResult:map(function(p1): UDim2
			-- upvalues: v3 (copy), v65 (copy)
			local YOffset = if v3 == nil then 0 else v3(p1)
			
			return UDim2.fromOffset(v65(p1), YOffset)
		end)
		
		local function v68(p1): number
			-- upvalues: Size1000 (upval)
			return p1.slotLeft + Size1000 / 2
		end
		
		local function v69(_)
			-- upvalues: NewSizeRatio (upval)
			return NewSizeRatio
		end
		
		return {
			containerSize = MapResult,
			boxSize = MapResult1,
			boxPosition = MapResult2,
			iconPosition = MapResult3,
			sidePosition = MapResult4,
			sideSize = JoinBindablesModule({ metrics = UseMemoResult, badgeWidth = UseBindingResult }, function(p1): UDim2
				-- upvalues: Size200 (upval), Thicker (upval), Size1000 (upval)
				local Metrics = p1.metrics
				
				return UDim2.fromOffset(math.max(0, Metrics.boxWidth - (Metrics.slotLeft + Size1000) - (if p1.badgeWidth > 0 then p1.badgeWidth + Size200 - Thicker else 0)), Size1000)
			end),
			sideTransparency = UseMemoResult:map(function(p1)
				-- upvalues: GetLabelTransparencyModule (upval)
				return GetLabelTransparencyModule(p1.progress)
			end),
			captionTransparency = UseMemoResult:map(function(p1)
				-- upvalues: GetLabelTransparencyModule (upval)
				return GetLabelTransparencyModule(1 - p1.progress)
			end),
			captionPosition = UseMemoResult:map(function(p1): UDim2
				-- upvalues: v69 (copy), v68 (copy)
				local YOffset = if v69 == nil then 0 else v69(p1)
				
				return UDim2.fromOffset(v68(p1), YOffset)
			end),
			expandedIndicatorPosition = UseMemoResult:map(function(p1): UDim2
				-- upvalues: Thicker (upval), Size1000 (upval)
				return UDim2.fromOffset(p1.boxLeft + p1.trailingRight + Thicker, Size1000 / 2)
			end),
			collapsedIndicatorPosition = UseMemoResult:map(function(p1): UDim2
				-- upvalues: HasValue (upval), Frame (upval), SizeRatio (upval), UseTokensModuleResult (upval), Thicker (upval), IsValueAbove (upval), Size50 (upval)
				local NewBoxLeft = p1.boxLeft + p1.glyphRight
				
				if not HasValue then
					return UDim2.fromOffset(NewBoxLeft - Size50, SizeRatio + Size50)
				end
				local YOffset = (if Frame.showCaption then SizeRatio - (UseTokensModuleResult.Size.Size_200 - Thicker) else 0) - Thicker
				
				if IsValueAbove then
					return UDim2.fromOffset(NewBoxLeft + UseTokensModuleResult.Size.Size_250 + Thicker * 2, YOffset)
				else
					return UDim2.fromOffset(NewBoxLeft + UseTokensModuleResult.Size.Size_50, YOffset)
				end
			end)
		}
	end, {
		UseMemoResult, Size1000, NewSizeRatio, Thicker, Size200, UseBindingResult,
		HasValue, IsValueAbove, Frame.showCaption, UseTokensModuleResult, SizeRatio,
		Size50
	})
	local IsIsResizing = Frame.isResizing == true
	local HasIndicator = Frame.indicator ~= nil
	local IsIsResizing1: boolean = HasIndicator and (IsIsResizing or UseMemoResult1.sideTransparency:getValue() < 1)
	local IsIsResizing2: boolean = HasIndicator and (IsIsResizing or UseMemoResult1.captionTransparency:getValue() < 1)
	
	return ReactModule.createElement(ViewModule, {
		Size = UseMemoResult1.containerSize,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Box = ReactModule.createElement(ViewModule, {
			ZIndex = 2,
			Position = UseMemoResult1.boxPosition,
			Size = UseMemoResult1.boxSize,
			tag = {
				["radius-medium clip"] = true,
				["bg-shift-200"] = Frame.isActive
			},
			onActivated = Frame.onActivated,
			onStateChanged = Frame.onStateChanged,
			selection = { Selectable = Frame.onActivated ~= nil },
			stateLayer = if Frame.onActivated == nil then { affordance = StateLayerAffordanceModule.None } else nil,
			ref = Frame.rowRef,
			testId = `{Frame.testId}--row`
		}, {
			Caption = if Frame.showCaption then ReactModule.createElement(ViewModule, {
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UseMemoResult1.captionPosition,
				Size = UDim2.fromOffset(Size1400, ScaledFontSize)
			}, {
				Text = ReactModule.createElement(TextModule, {
					Text = Frame.text,
					textStyle = UseMemoResult1.captionTransparency:map(function(Transparency)
						return { Transparency = Transparency }
					end),
					tag = {
						["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
						["content-emphasis"] = Frame.isActive,
						["content-default"] = not Frame.isActive
					},
					testId = `{Frame.testId}--caption`
				})
			}) else nil,
			Icon = ReactModule.createElement(ViewModule, {
				tag = "row align-x-center align-y-center size-1000-1000",
				Position = UseMemoResult1.iconPosition
			}, Frame.icon),
			Label = if Frame.showSideLabel then ReactModule.createElement(ViewModule, {
				tag = "row align-y-center padding-x-small",
				Position = UseMemoResult1.sidePosition,
				Size = UseMemoResult1.sideSize
			}, {
				Text = ReactModule.createElement(TextModule, {
					Text = Frame.text,
					textStyle = UseMemoResult1.sideTransparency:map(function(Transparency)
						return { Transparency = Transparency }
					end),
					tag = {
						["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
						["content-emphasis"] = Frame.isActive,
						["content-default"] = not Frame.isActive
					},
					testId = `{Frame.testId}--text`
				})
			}) else nil
		}),
		ExpandedIndicator = if IsIsResizing1 then ReactModule.createElement(ViewModule, {
			ZIndex = 3,
			tag = "auto-x",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UseMemoResult1.expandedIndicatorPosition,
			onAbsoluteSizeChanged = UseResult,
			Size = UDim2.fromOffset(0, YOffset),
			padding = Thicker,
			testId = `{Frame.testId}--indicator-expanded`
		}, {
			Badge = ReactModule.createElement(MorphingRowIndicatorModule, {
				indicator = Frame.indicator,
				size = Large,
				transparency = UseMemoResult1.sideTransparency,
				testId = `{Frame.testId}--expanded-badge`
			})
		}) else nil,
		CollapsedIndicator = if IsIsResizing2 then ReactModule.createElement(ViewModule, {
			ZIndex = 3,
			tag = "auto-x radius-circle",
			AnchorPoint = if HasValue then if IsValueAbove then Vector2.new(1, 0) else Vector2.new(0.5, 0) else Vector2.new(0.5, 0.5),
			Position = UseMemoResult1.collapsedIndicatorPosition,
			Size = UDim2.fromOffset(0, Size400 + Thicker * 2),
			backgroundStyle = if Frame.indicatorPlate == nil then nil else JoinBindablesModule({
				style = Frame.indicatorPlate,
				fade = UseMemoResult1.captionTransparency
			}, function(p1)
				-- upvalues: BlendTransparenciesModule (upval)
				return {
					Color3 = p1.style.Color3,
					Transparency = BlendTransparenciesModule(p1.style.Transparency, p1.fade)
				}
			end),
			testId = `{Frame.testId}--indicator-collapsed`
		}, {
			Badge = ReactModule.createElement(MorphingRowIndicatorModule, {
				indicator = Frame.indicator,
				mask = Frame.indicatorMask,
				transparency = UseMemoResult1.captionTransparency,
				testId = `{Frame.testId}--collapsed-badge`
			})
		}) else nil
	})
end