local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local MorphingRowIndicatorModule = require(script.Parent.MorphingRowIndicator)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local JoinBindablesModule = require(Foundation.Utility.joinBindables)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function _(p1: number): number
	return (math.clamp(p1 / 0.25, 0, 1))
end

local _ = function(p1, p2, p3)
	return p1:map(function(p4): UDim2
		-- upvalues: p3 (copy), p2 (copy)
		return UDim2.fromOffset(p2(p4), if p3 == nil then 0 else p3(p4))
	end)
end

local list = {
	function(Transparency)
		return { Transparency = Transparency }
	end,
	function(p1)
		-- upvalues: BlendTransparenciesModule (copy)
		return {
			Color3 = p1.style.Color3,
			Transparency = BlendTransparenciesModule(p1.style.Transparency, p1.fade)
		}
	end
}

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), StatusIndicatorSizeModule (copy), ReactModule (copy), JoinBindablesModule (copy), StateLayerAffordanceModule (copy), list (copy), ViewModule (copy), TextModule (copy), MorphingRowIndicatorModule (copy)
	local UseTokensModuleResult = nil
	local Size1000 = nil
	local Size600 = nil
	local Size200 = nil
	local Size = nil
	local ScaledFontSize = nil
	local SizeRatio = nil
	local NewSizeRatio = nil
	local HasValue = nil
	local IsValueAbove = nil
	local Thicker = nil
	local Size50 = nil
	local UseBindingResult = nil
	local UseBindingResult2 = nil
	local YOffset = nil
	local UseMemoResult = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	UseTokensModuleResult = UseTokensModule()
	Size1000 = UseTokensModuleResult.Size.Size_1000
	Size600 = UseTokensModuleResult.Size.Size_600
	Size200 = UseTokensModuleResult.Size.Size_200
	local Size1400 = UseTokensModuleResult.Size.Size_1400
	Size = if p1.showCaption then Size1400 else Size1000
	ScaledFontSize = UseTokensModuleResult.Typography.CaptionSmall.FontSize * UseTokensModuleResult.Typography.CaptionSmall.LineHeight
	SizeRatio = (Size1000 - Size600) / 2
	NewSizeRatio = SizeRatio + Size600 + UseTokensModuleResult.Size.Size_100
	local Value = p1.indicator and p1.indicator.value
	HasValue = Value ~= nil
	IsValueAbove = Value ~= nil and Value >= 10
	Thicker = UseTokensModuleResult.Stroke.Thicker
	Size50 = UseTokensModuleResult.Size.Size_50
	local Size400 = if HasValue then UseTokensModuleResult.Size.Size_400 else UseTokensModuleResult.Size.Size_200
	local Size500 = if HasValue then UseTokensModuleResult.Size.Size_500 else Size400
	local Large = if HasValue then StatusIndicatorSizeModule.Large else nil
	UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	YOffset = Size500 + Thicker * 2
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: YOffset (ref), UseBindingResult2 (ref)
		local X = Frame.AbsoluteSize.X
		local Y: number = Frame.AbsoluteSize.Y
		
		if YOffset > 0 and Y > 0 then
			X = X * YOffset / Y
		end
		UseBindingResult2(X)
	end, { UseBindingResult2, YOffset })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseBindingResult2 (ref)
		if p1.indicator == nil then
			UseBindingResult2(0)
		end
	end, { p1.indicator, UseBindingResult2 })
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (ref), Size1000 (ref), p1 (copy), NewSizeRatio (ref), ScaledFontSize (ref), Size200 (ref), ReactModule (upval), Size (ref), SizeRatio (ref), Size600 (ref)
		local Size300 = UseTokensModuleResult.Size.Size_300
		local Size100 = UseTokensModuleResult.Size.Size_100
		local NewSize = Size300 + Size100 + Size1000 / 2
		local Size1: number = Size1000
		local NewNewSizeRatio = if p1.showCaption then NewSizeRatio + ScaledFontSize + Size200 else Size1000
		local NewSizeDelta = NewSize - Size1000 / 2
		
		return ReactModule.joinBindings({ railWidth = p1.railWidth, progress = p1.collapseProgress }):map(function(p2)
			-- upvalues: Size300 (copy), Size (upval), p1 (upval), NewSize (copy), Size100 (copy), NewSizeDelta (copy), SizeRatio (upval), Size600 (upval), Size200 (upval), Size1 (copy), NewNewSizeRatio (copy)
			local RailWidth = p2.railWidth
			local Progress: number = p2.progress
			local RailWidthDelta = RailWidth - 2 * Size300
			local NewSize1 = Size + (1 - Progress) * (RailWidthDelta - Size)
			local NewNewSize = if p1.showCaption then (NewSize - Size / 2) * Progress + Size300 * (1 - Progress) else Size100 * Progress
			local NewSizeDeltaDelta = if p1.showCaption then NewSizeDelta - NewNewSize else Size100 * (1 - Progress)
			
			return {
				progress = Progress,
				flowWidth = if p1.showCaption then RailWidth else RailWidthDelta,
				boxWidth = NewSize1,
				boxLeft = NewNewSize,
				height = Size1 + Progress * (NewNewSizeRatio - Size1),
				slotLeft = NewSizeDeltaDelta,
				glyphRight = NewSizeDeltaDelta + SizeRatio + Size600,
				trailingRight = NewSize1 - Size200
			}
		end)
	end, {
		p1.railWidth, p1.collapseProgress, p1.showCaption, UseTokensModuleResult,
		Size1000, Size600, Size200, Size, ScaledFontSize, NewSizeRatio, SizeRatio
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (ref), Size1000 (ref), JoinBindablesModule (upval), UseBindingResult (ref), Size200 (ref), Thicker (ref), NewSizeRatio (ref), HasValue (ref), p1 (copy), SizeRatio (ref), UseTokensModuleResult (ref), IsValueAbove (ref), Size50 (ref)
		local function v96(p2)
			return p2.flowWidth
		end
		
		local function v97(p2)
			return p2.height
		end
		
		local MapResult = UseMemoResult:map(function(p2): UDim2
			-- upvalues: v97 (copy), v96 (copy)
			return UDim2.fromOffset(v96(p2), if v97 == nil then 0 else v97(p2))
		end)
		
		local function v99(p2)
			return p2.boxWidth
		end
		
		local function v100(p2)
			return p2.height
		end
		
		local MapResult1 = UseMemoResult:map(function(p2): UDim2
			-- upvalues: v100 (copy), v99 (copy)
			return UDim2.fromOffset(v99(p2), if v100 == nil then 0 else v100(p2))
		end)
		
		local function v102(p2)
			return p2.boxLeft
		end
		
		local v1 = nil
		local MapResult2 = UseMemoResult:map(function(p2): UDim2
			-- upvalues: v1 (copy), v102 (copy)
			return UDim2.fromOffset(v102(p2), if v1 == nil then 0 else v1(p2))
		end)
		
		local function v105(p2)
			return p2.slotLeft
		end
		
		local v2 = nil
		local MapResult3 = UseMemoResult:map(function(p2): UDim2
			-- upvalues: v2 (copy), v105 (copy)
			return UDim2.fromOffset(v105(p2), if v2 == nil then 0 else v2(p2))
		end)
		
		local function v108(p2)
			-- upvalues: Size1000 (upval)
			return p2.slotLeft + Size1000
		end
		
		local v3 = nil
		local MapResult4 = UseMemoResult:map(function(p2): UDim2
			-- upvalues: v3 (copy), v108 (copy)
			return UDim2.fromOffset(v108(p2), if v3 == nil then 0 else v3(p2))
		end)
		
		local function v111(p2): number
			-- upvalues: Size1000 (upval)
			return p2.slotLeft + Size1000 / 2
		end
		
		local function v112(_)
			-- upvalues: NewSizeRatio (upval)
			return NewSizeRatio
		end
		
		return {
			containerSize = MapResult,
			boxSize = MapResult1,
			boxPosition = MapResult2,
			iconPosition = MapResult3,
			sidePosition = MapResult4,
			sideSize = JoinBindablesModule({ metrics = UseMemoResult, badgeWidth = UseBindingResult }, function(p2): UDim2
				-- upvalues: Size200 (upval), Thicker (upval), Size1000 (upval)
				local Metrics = p2.metrics
				
				return UDim2.fromOffset(math.max(0, Metrics.boxWidth - (Metrics.slotLeft + Size1000) - (if p2.badgeWidth > 0 then p2.badgeWidth + Size200 - Thicker else 0)), Size1000)
			end),
			sideTransparency = UseMemoResult:map(function(p2): number
				return (math.clamp(p2.progress / 0.25, 0, 1))
			end),
			captionTransparency = UseMemoResult:map(function(p2): number
				return (math.clamp((1 - p2.progress) / 0.25, 0, 1))
			end),
			captionPosition = UseMemoResult:map(function(p2): UDim2
				-- upvalues: v112 (copy), v111 (copy)
				return UDim2.fromOffset(v111(p2), if v112 == nil then 0 else v112(p2))
			end),
			expandedIndicatorPosition = UseMemoResult:map(function(p2): UDim2
				-- upvalues: Thicker (upval), Size1000 (upval)
				return UDim2.fromOffset(p2.boxLeft + p2.trailingRight + Thicker, Size1000 / 2)
			end),
			collapsedIndicatorPosition = UseMemoResult:map(function(p2): UDim2
				-- upvalues: HasValue (upval), p1 (upval), SizeRatio (upval), UseTokensModuleResult (upval), Thicker (upval), IsValueAbove (upval), Size50 (upval)
				local NewBoxLeft = p2.boxLeft + p2.glyphRight
				
				if HasValue then
					local YOffset = (if p1.showCaption then SizeRatio - (UseTokensModuleResult.Size.Size_200 - Thicker) else 0) - Thicker
					
					return if IsValueAbove then UDim2.fromOffset(NewBoxLeft + UseTokensModuleResult.Size.Size_250 + Thicker * 2, YOffset) else UDim2.fromOffset(NewBoxLeft + UseTokensModuleResult.Size.Size_50, YOffset)
				else
					return UDim2.fromOffset(NewBoxLeft - Size50, SizeRatio + Size50)
				end
			end)
		}
	end, {
		UseMemoResult, Size1000, NewSizeRatio, Thicker, Size200, UseBindingResult,
		HasValue, IsValueAbove, p1.showCaption, UseTokensModuleResult, SizeRatio,
		Size50
	})
	local IsIsResizing = p1.isResizing == true
	local HasIndicator = p1.indicator ~= nil
	local IsIsResizing1: boolean = if HasIndicator then IsIsResizing or UseMemoResult1.sideTransparency.getValue(UseMemoResult1.sideTransparency) < 1 else HasIndicator
	local IsIsResizing2: boolean = if HasIndicator then IsIsResizing or UseMemoResult1.captionTransparency.getValue(UseMemoResult1.captionTransparency) < 1 else HasIndicator
	local config = {
		ZIndex = 2,
		Position = UseMemoResult1.boxPosition,
		Size = UseMemoResult1.boxSize,
		tag = {
			["radius-medium clip"] = true,
			["bg-shift-200"] = p1.isActive
		},
		onActivated = p1.onActivated,
		onStateChanged = p1.onStateChanged,
		selection = { Selectable = p1.onActivated ~= nil },
		stateLayer = if p1.onActivated == nil then { affordance = StateLayerAffordanceModule.None } else nil,
		ref = p1.rowRef,
		testId = ("" .. tostring(p1.testId)) .. "--row"
	}
	local JsxResult = nil
	
	if p1.showCaption then
		local config1 = {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UseMemoResult1.captionPosition,
			Size = UDim2.fromOffset(Size1400, ScaledFontSize)
		}
		local Text = p1.text
		local CResultEntry = CResult[2]
		
		if CResult[1] ~= UseMemoResult1.captionTransparency then
			CResultEntry = UseMemoResult1.captionTransparency.map(UseMemoResult1.captionTransparency, list[1])
			CResult[1] = UseMemoResult1.captionTransparency
			CResult[2] = CResultEntry
		end
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, config1, {
			Text = ReactCompilerRuntimeModule.jsx(TextModule, {
				Text = Text,
				textStyle = CResultEntry,
				tag = {
					["size-full-0 auto-y text-caption-small text-align-x-center text-truncate-end"] = true,
					["content-emphasis"] = p1.isActive,
					["content-default"] = not p1.isActive
				},
				testId = ("" .. tostring(p1.testId)) .. "--caption"
			})
		})
	else
		JsxResult = nil
	end
	local JsxResult2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
		tag = "row align-x-center align-y-center size-1000-1000",
		Position = UseMemoResult1.iconPosition
	}, p1.icon)
	local JsxResult3 = nil
	
	if p1.showSideLabel then
		local Text = p1.text
		local CResultEntry = CResult[4]
		
		if CResult[3] ~= UseMemoResult1.sideTransparency then
			CResultEntry = UseMemoResult1.sideTransparency.map(UseMemoResult1.sideTransparency, list[1])
			CResult[3] = UseMemoResult1.sideTransparency
			CResult[4] = CResultEntry
		end
		JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "row align-y-center padding-x-small",
			Position = UseMemoResult1.sidePosition,
			Size = UseMemoResult1.sideSize
		}, {
			Text = ReactCompilerRuntimeModule.jsx(TextModule, {
				Text = Text,
				textStyle = CResultEntry,
				tag = {
					["size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end"] = true,
					["content-emphasis"] = p1.isActive,
					["content-default"] = not p1.isActive
				},
				testId = ("" .. tostring(p1.testId)) .. "--text"
			})
		})
	else
		JsxResult3 = nil
	end
	local JsxResult4 = ReactCompilerRuntimeModule.jsx(ViewModule, config, {
		Caption = JsxResult,
		Icon = JsxResult2,
		Label = JsxResult3
	})
	local JsxResult1 = if IsIsResizing1 then ReactCompilerRuntimeModule.jsx(ViewModule, {
		ZIndex = 3,
		tag = "auto-x",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UseMemoResult1.expandedIndicatorPosition,
		onAbsoluteSizeChanged = UseResult,
		Size = UDim2.fromOffset(0, YOffset),
		padding = Thicker,
		testId = ("" .. tostring(p1.testId)) .. "--indicator-expanded"
	}, {
		Badge = ReactCompilerRuntimeModule.jsx(MorphingRowIndicatorModule, {
			indicator = p1.indicator,
			size = Large,
			transparency = UseMemoResult1.sideTransparency,
			testId = ("" .. tostring(p1.testId)) .. "--expanded-badge"
		})
	}) else nil
	local CollapsedIndicator = nil
	
	if IsIsResizing2 then
		local _Vector2: Vector2 = if HasValue then if IsValueAbove then Vector2.new(1, 0) else Vector2.new(0.5, 0) else Vector2.new(0.5, 0.5)
		local _UDim2 = UDim2.fromOffset(0, Size400 + Thicker * 2)
		local JoinBindablesModuleResult = if p1.indicatorPlate == nil then nil else JoinBindablesModule({
			style = p1.indicatorPlate,
			fade = UseMemoResult1.captionTransparency
		}, list[2])
		local Text = ("" .. tostring(p1.testId)) .. "--indicator-collapsed"
		local Indicator = p1.indicator
		local IndicatorMask = p1.indicatorMask
		local Text1 = ("" .. tostring(p1.testId)) .. "--collapsed-badge"
		local _ = CResult[14]
		local JsxResult11 = CResult[15]
		
		if CResult[5] ~= p1.indicator or CResult[6] ~= p1.indicatorMask or CResult[7] ~= UseMemoResult1.captionTransparency or CResult[8] ~= UseMemoResult1.collapsedIndicatorPosition or CResult[9] ~= _Vector2 or (CResult[10] ~= _UDim2 or CResult[11] ~= JoinBindablesModuleResult or CResult[12] ~= Text or CResult[13] ~= Text1) then
			local JsxResult5 = ReactCompilerRuntimeModule.jsx(MorphingRowIndicatorModule, {
				indicator = Indicator,
				mask = IndicatorMask,
				transparency = UseMemoResult1.captionTransparency,
				testId = Text1
			})
			JsxResult11 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				ZIndex = 3,
				tag = "auto-x radius-circle",
				AnchorPoint = _Vector2,
				Position = UseMemoResult1.collapsedIndicatorPosition,
				Size = _UDim2,
				backgroundStyle = JoinBindablesModuleResult,
				testId = Text
			}, { Badge = JsxResult5 })
			local IndicatorMask1 = p1.indicatorMask
			local CaptionTransparency = UseMemoResult1.captionTransparency
			local CollapsedIndicatorPosition = UseMemoResult1.collapsedIndicatorPosition
			CResult[5] = p1.indicator
			CResult[6] = IndicatorMask1
			CResult[7] = CaptionTransparency
			CResult[8] = CollapsedIndicatorPosition
			CResult[9] = _Vector2
			CResult[10] = _UDim2
			CResult[11] = JoinBindablesModuleResult
			CResult[12] = Text
			CResult[13] = Text1
			CResult[14] = JsxResult5
			CResult[15] = JsxResult11
		end
		CollapsedIndicator = JsxResult11
	else
		CollapsedIndicator = nil
	end
	return ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 3, Size = UseMemoResult1.containerSize }, {
		Box = JsxResult4,
		ExpandedIndicator = JsxResult1,
		CollapsedIndicator = CollapsedIndicator
	})
end