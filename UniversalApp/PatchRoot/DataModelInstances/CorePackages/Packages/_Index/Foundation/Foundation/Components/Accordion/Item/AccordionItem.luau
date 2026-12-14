local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local Icon = require(Parent.BuilderIcons).Icon
local DividerModule = require(Foundation.Components.Divider)
local IconModule = require(Foundation.Components.Icon)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseAccordionModule = require(script.Parent.Parent.useAccordion)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local InputPlacementModule = require(Foundation.Enums.InputPlacement)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Providers.Style.Tokens)
local UseAccordionItemVariantsModule = require(script.Parent.Parent.useAccordionItemVariants)
local config = { hasDivider = true, isExpanded = false }

local function _(p1)
	return {
		easingStyle = p1.Ease.StandardOut,
		duration = p1.Time.Time_300
	}
end

local list = {
	function(YOffset): UDim2
		return UDim2.new(1, 0, 0, YOffset)
	end,
	{ FlexMode = Enum.UIFlexMode.None }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePreferencesModule (copy), ReactModule (copy), ReactOtterModule (copy), UseAccordionModule (copy), UseAccordionItemVariantsModule (copy), InputPlacementModule (copy), TextModule (copy), WithCommonPropsModule (copy), IconModule (copy), ViewModule (copy), Icon (copy), list (copy), DividerModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult = nil
	local ReducedMotion = nil
	local UseMemoResult = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseRefResult = nil
	local Callback1 = nil
	local Callback = nil
	local UseRefResult1 = nil
	local UseResult = nil
	local CResult = ReactCompilerRuntimeModule.c(59)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseTokensModuleResult = UseTokensModule()
	ReducedMotion = UsePreferencesModule().reducedMotion
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (ref)
		local UseTokensModuleResult1 = UseTokensModuleResult
		
		return {
			easingStyle = UseTokensModuleResult1.Ease.StandardOut,
			duration = UseTokensModuleResult1.Time.Time_300
		}
	end, { UseTokensModuleResult })
	UseStateResult, UseStateResult2 = ReactModule.useState(WithDefaultsModuleResult1.isExpanded)
	UseRefResult = ReactModule.useRef(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	Callback1 = UseAnimatedBindingResult2
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(0, function()
		-- upvalues: UseRefResult (ref), UseStateResult2 (ref)
		if UseRefResult.current then
			UseStateResult2(false)
			UseRefResult.current = false
		end
	end)
	Callback = UseAnimatedBindingResult2_1
	UseRefResult1 = ReactModule.useRef(nil)
	UseResult = ReactModule.useCallback(function()
		-- upvalues: ReducedMotion (ref), Callback (ref), ReactOtterModule (upval), Callback1 (ref), UseStateResult2 (ref), UseRefResult (ref), UseMemoResult (ref)
		if ReducedMotion then
			Callback((ReactOtterModule.instant(0)))
			Callback1((ReactOtterModule.instant(0)))
			UseStateResult2(false)
			UseRefResult.current = false
			
			return
		else
			UseRefResult.current = true
			Callback(ReactOtterModule.ease(0, UseMemoResult))
			Callback1(ReactOtterModule.ease(0, UseMemoResult))
		end
	end, { ReducedMotion, UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (ref), UseStateResult (ref), ReducedMotion (ref), Callback (ref), ReactOtterModule (upval), UseMemoResult (ref)
		if UseRefResult1 and UseRefResult1.current and UseStateResult then
			if ReducedMotion then
				Callback((ReactOtterModule.instant(UseRefResult1.current.AbsoluteSize.Y)))
				
				return
			end
			Callback(ReactOtterModule.ease(UseRefResult1.current.AbsoluteSize.Y, UseMemoResult))
		end
	end, {
		UseRefResult1,
		UseStateResult,
		ReducedMotion,
		UseMemoResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), WithDefaultsModuleResult1 (ref), UseResult (ref), UseStateResult2 (ref)
		if UseStateResult and not WithDefaultsModuleResult1.isExpanded then
			UseResult()
			
			return
		else
			UseStateResult2(WithDefaultsModuleResult1.isExpanded)
		end
	end, { WithDefaultsModuleResult1.isExpanded })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), ReducedMotion (ref), Callback1 (ref), ReactOtterModule (upval), UseMemoResult (ref)
		if UseStateResult then
			if ReducedMotion then
				Callback1((ReactOtterModule.instant(-180)))
				
				return
			end
			Callback1(ReactOtterModule.ease(-180, UseMemoResult))
		end
	end, { UseStateResult, ReducedMotion, UseMemoResult })
	local UseAccordionModuleResult = UseAccordionModule()
	local OnAccordionItemActivatedFunction = UseAccordionModuleResult.onAccordionItemActivated
	local ChevronPosition = UseAccordionModuleResult.chevronPosition
	local UseAccordionItemVariantsModuleResult = UseAccordionItemVariantsModule(UseTokensModuleResult, UseAccordionModuleResult.itemSize, UseAccordionModuleResult.isContained)
	local IsChevronPositionMatch = ChevronPosition == InputPlacementModule.Start
	local LayoutOrder: number = if IsChevronPositionMatch then 3 else 1
	local LayoutOrder1: number = if IsChevronPositionMatch then 1 else 3
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (ref), UseResult (ref), UseStateResult2 (ref)
		if UseStateResult then
			UseResult()
			
			return
		else
			UseStateResult2(true)
		end
	end, { UseStateResult })
	local OnActivated = if WithDefaultsModuleResult1.onActivated then WithDefaultsModuleResult1.onActivated elseif OnAccordionItemActivatedFunction then OnAccordionItemActivatedFunction(WithDefaultsModuleResult1.id, UseStateResult) else UseResult2
	WithDefaultsModuleResult1.testId = (("" .. tostring(UseAccordionModuleResult.testId)) .. "--item-") .. tostring(WithDefaultsModuleResult1.id)
	local HasDescription = WithDefaultsModuleResult1.description ~= nil
	local Text = WithDefaultsModuleResult1.text
	local Tag = UseAccordionItemVariantsModuleResult.text.tag
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Tag or CResult[2] ~= HasDescription then
		CResultEntry = {
			[UseAccordionItemVariantsModuleResult.text.tag] = true,
			grow = not HasDescription,
			["size-full-0"] = HasDescription
		}
		CResult[1] = Tag
		CResult[2] = HasDescription
		CResult[3] = CResultEntry
	end
	local Text6 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--title"
	local Text7 = WithDefaultsModuleResult.text
	local CResultEntry5 = CResult[7]
	
	if CResult[4] ~= Text7 or CResult[5] ~= CResultEntry or CResult[6] ~= Text6 then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			Text = Text,
			tag = CResultEntry,
			testId = Text6
		})
		CResult[4] = Text7
		CResult[5] = CResultEntry
		CResult[6] = Text6
		CResult[7] = CResultEntry5
	end
	local Icon1 = if WithDefaultsModuleResult1.icon then WithDefaultsModuleResult1.icon else WithDefaultsModuleResult1.leadingIcon
	local StateLayer = UseAccordionItemVariantsModuleResult.container.stateLayer
	local Tag1 = UseAccordionItemVariantsModuleResult.container.tag
	local CResultEntry1 = CResult[12]
	
	if CResult[8] ~= Ref or CResult[9] ~= WithDefaultsModuleResult or CResult[10] ~= StateLayer or CResult[11] ~= Tag1 then
		CResultEntry1 = WithCommonPropsModule(WithDefaultsModuleResult1, {
			tag = UseAccordionItemVariantsModuleResult.container.tag,
			AutomaticSize = Enum.AutomaticSize.Y,
			stateLayer = UseAccordionItemVariantsModuleResult.container.stateLayer,
			ref = Ref
		})
		CResult[8] = Ref
		CResult[9] = WithDefaultsModuleResult
		CResult[10] = StateLayer
		CResult[11] = Tag1
		CResult[12] = CResultEntry1
	end
	local Tag3 = UseAccordionItemVariantsModuleResult.header.tag
	local Y = if HasDescription then Enum.AutomaticSize.Y else nil
	local Text9 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--header"
	local Icon2 = nil
	
	if Icon1 then
		local Name = if type(Icon1) == "table" then Icon1.name else Icon1
		local Variant = if type(Icon1) == "table" then Icon1.variant else nil
		local Style = UseAccordionItemVariantsModuleResult.icon.style
		local Size = UseAccordionItemVariantsModuleResult.icon.size
		local Text10 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--leading-icon"
		local JsxResult4 = CResult[19]
		
		if CResult[13] ~= Size or CResult[14] ~= Style or (CResult[15] ~= LayoutOrder or CResult[16] ~= Name or CResult[17] ~= Variant or CResult[18] ~= Text10) then
			JsxResult4 = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = LayoutOrder,
				name = Name,
				variant = Variant,
				style = Style,
				size = Size,
				testId = Text10
			})
			CResult[13] = Size
			CResult[14] = Style
			CResult[15] = LayoutOrder
			CResult[16] = Name
			CResult[17] = Variant
			CResult[18] = Text10
			CResult[19] = JsxResult4
		end
		Icon2 = JsxResult4
	else
		Icon2 = nil
	end
	local CResultEntry2 = if HasDescription then nil else CResultEntry5
	local TextContainer = nil
	
	if HasDescription then
		local Tag2 = UseAccordionItemVariantsModuleResult.textContainer.tag
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--text-container"
		local Description = WithDefaultsModuleResult1.description
		local Tag21 = UseAccordionItemVariantsModuleResult.description.tag
		local Text8 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--description"
		local Description1 = WithDefaultsModuleResult.description
		local JsxResult1 = CResult[23]
		
		if CResult[20] ~= Description1 or (CResult[21] ~= Tag21 or CResult[22] ~= Text8) then
			JsxResult1 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 3,
				TextWrapped = false,
				Text = Description,
				TextTruncate = Enum.TextTruncate.AtEnd,
				tag = Tag21,
				testId = Text8
			})
			CResult[20] = Description1
			CResult[21] = Tag21
			CResult[22] = Text8
			CResult[23] = JsxResult1
		end
		local JsxResult = CResult[28]
		
		if CResult[24] ~= Tag2 or CResult[25] ~= CResultEntry5 or CResult[26] ~= Text1 or CResult[27] ~= JsxResult1 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag2, testId = Text1 }, { Title = CResultEntry5, Description = JsxResult1 })
			CResult[24] = Tag2
			CResult[25] = CResultEntry5
			CResult[26] = Text1
			CResult[27] = JsxResult1
			CResult[28] = JsxResult
		end
		TextContainer = JsxResult
	else
		TextContainer = nil
	end
	local Text4 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--collapse-icon-container"
	local Style = UseAccordionItemVariantsModuleResult.icon.style
	local Size = UseAccordionItemVariantsModuleResult.icon.size
	local Text5 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--collapse-icon"
	local _ = CResult[42]
	local _ = CResult[43]
	local CResultEntry4 = CResult[44]
	
	if CResult[29] ~= UseAnimatedBindingResult or CResult[30] ~= Tag3 or CResult[31] ~= Size or CResult[32] ~= Style or CResult[33] ~= LayoutOrder1 or CResult[34] ~= OnActivated or CResult[35] ~= Y or CResult[36] ~= Text9 or CResult[37] ~= Icon2 or CResult[38] ~= CResultEntry2 or CResult[39] ~= TextContainer or CResult[40] ~= Text4 or CResult[41] ~= Text5 then
		local JsxResult2 = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = Icon.ChevronLargeDown,
			Rotation = UseAnimatedBindingResult,
			style = Style,
			size = Size,
			testId = Text5
		})
		local JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "auto-xy",
			LayoutOrder = LayoutOrder1,
			testId = Text4
		}, { Icon = JsxResult2 })
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = Tag3,
			AutomaticSize = Y,
			onActivated = OnActivated,
			testId = Text9
		}, {
			Icon = Icon2,
			Title = CResultEntry2,
			TextContainer = TextContainer,
			CollapseIcon = JsxResult3
		})
		CResult[29] = UseAnimatedBindingResult
		CResult[30] = Tag3
		CResult[31] = Size
		CResult[32] = Style
		CResult[33] = LayoutOrder1
		CResult[34] = OnActivated
		CResult[35] = Y
		CResult[36] = Text9
		CResult[37] = Icon2
		CResult[38] = CResultEntry2
		CResult[39] = TextContainer
		CResult[40] = Text4
		CResult[41] = Text5
		CResult[42] = JsxResult2
		CResult[43] = JsxResult3
		CResult[44] = CResultEntry4
	end
	local Content = nil
	if UseStateResult then
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--content"
		local MapResult = if UseAnimatedBindingResult1 then UseAnimatedBindingResult1.map(UseAnimatedBindingResult1, list[1]) else nil
		local Tag11 = UseAccordionItemVariantsModuleResult.content.tag
		local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--animated-content"
		local Children = WithDefaultsModuleResult1.children
		local Children1 = WithDefaultsModuleResult.children
		local _ = CResult[51]
		local CResultEntry3 = CResult[52]
		
		if CResult[45] ~= Children1 or CResult[46] ~= UseResult1 or CResult[47] ~= Tag11 or CResult[48] ~= Text2 or CResult[49] ~= MapResult or CResult[50] ~= Text3 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Tag11,
				ref = UseRefResult1,
				onAbsoluteSizeChanged = UseResult1,
				flexItem = list[2],
				testId = Text3
			}, { Children })
			CResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "col",
				LayoutOrder = 2,
				ClipsDescendants = true,
				testId = Text2,
				Size = MapResult
			}, { AnimatedContainer = JsxResult })
			CResult[45] = Children1
			CResult[46] = UseResult1
			CResult[47] = Tag11
			CResult[48] = Text2
			CResult[49] = MapResult
			CResult[50] = Text3
			CResult[51] = JsxResult
			CResult[52] = CResultEntry3
		end
		Content = CResultEntry3
	else
		Content = nil
	end
	local Divider = nil
	if WithDefaultsModuleResult1.hasDivider then
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--divider"
		local CResultEntry11 = CResult[54]
		
		if CResult[53] ~= Text1 then
			CResultEntry11 = ReactCompilerRuntimeModule.jsx(DividerModule, { LayoutOrder = 3, testId = Text1 })
			CResult[53] = Text1
			CResult[54] = CResultEntry11
		end
		Divider = CResultEntry11
	else
		Divider = nil
	end
	local CResultEntry21 = CResult[59]
	
	if CResult[55] ~= CResultEntry1 or CResult[56] ~= CResultEntry4 or CResult[57] ~= Content or CResult[58] ~= Divider then
		CResultEntry21 = ReactModule.createElement(ViewModule, CResultEntry1, {
			Header = CResultEntry4,
			Content = Content,
			Divider = Divider
		})
		CResult[55] = CResultEntry1
		CResult[56] = CResultEntry4
		CResult[57] = Content
		CResult[58] = Divider
		CResult[59] = CResultEntry21
	end
	return CResultEntry21
end))