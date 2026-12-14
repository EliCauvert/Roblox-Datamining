local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local CheckboxModule = require(Components.Checkbox)
local DividerModule = require(Components.Divider)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local ListItemInputTypeModule = require(Foundation.Enums.ListItemInputType)
local RadioGroupModule = require(Components.RadioGroup)
local TextModule = require(Components.Text)
local ToggleModule = require(Components.Toggle)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Components.View)
local DevAssertModule = require(Foundation.Utility.devAssert)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseListItemVariantsModule = require(script.Parent.useListItemVariants)
local ListAccessoryModule = require(script.Parent.ListAccessory)
local UseListAccessoryVariantsModule = require(script.Parent.useListAccessoryVariants)
local UseListModule = require(script.Parent.Parent.useList)
local config = {
	[InputSizeModule.XSmall] = "gap-xxsmall",
	[InputSizeModule.Small] = "gap-xxsmall",
	[InputSizeModule.Medium] = "gap-xsmall",
	[InputSizeModule.Large] = "gap-xsmall"
}
local t = {}
local JsxResults = {
	{
		tag = "row flex-between align-x-center align-y-center fill gap-medium auto-y",
		LayoutOrder = 1
	},
	{
		LayoutOrder = 0,
		tag = { ["col auto-xy"] = true, ["gap-xsmall"] = false }
	},
	{
		tag = "align-x-center align-y-center auto-xy",
		LayoutOrder = 2
	},
	{
		tag = "align-x-center align-y-center auto-xy",
		LayoutOrder = 3
	},
	{ tag = "row size-full-0 auto-y", LayoutOrder = 2 },
	false,
	false,
	false
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), t (copy), FlagsModule (copy), DevAssertModule (copy), UseListModule (copy), InputSizeModule (copy), UseTokensModule (copy), UseListItemVariantsModule (copy), UseListAccessoryVariantsModule (copy), config (copy), ReactModule (copy), ListItemInputTypeModule (copy), ListAccessoryModule (copy), EscapeRichTextModule (copy), TextModule (copy), ViewModule (copy), JsxResults (copy), IconModule (copy), BuilderIconsModule (copy), RadioGroupModule (copy), CheckboxModule (copy), ToggleModule (copy), DividerModule (copy)
	local Frame = nil
	local HasOnActivated = nil
	local Callback = nil
	local UseMemoResult1 = nil
	local UseMemoResult4 = nil
	local Callback1 = nil
	local CResult = ReactCompilerRuntimeModule.c(66)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, t)
	Frame = WithDefaultsModuleResult
	
	if FlagsModule.FoundationListItemDecoupledInput then
		local HasOnActivated1: boolean = typeof(Frame.input) == "table" and Frame.input.onActivated ~= nil
		DevAssertModule(not (Frame.onActivated ~= nil and HasOnActivated1), "ListItem: set `onActivated` on the item or on `input`, not both.")
	end
	local UseListModuleResult = UseListModule()
	local Size = UseListModuleResult.size or InputSizeModule.Medium
	local UseTokensModuleResult = UseTokensModule()
	local UseListItemVariantsModuleResult = UseListItemVariantsModule(UseTokensModuleResult, Size)
	local Icon = UseListAccessoryVariantsModule(UseTokensModuleResult, Size, "Icon")
	local Entry = config[Size]
	HasOnActivated = typeof(Frame.onActivated) == "table" and Frame.onActivated.onActivated ~= nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: HasOnActivated (ref), Frame (ref)
		return if HasOnActivated then Frame.onActivated.onActivated elseif Frame.onActivated == nil then nil else Frame.onActivated
	end, { Frame.onActivated, HasOnActivated })
	Callback = UseMemoResult
	UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FlagsModule (upval), Frame (ref), HasOnActivated (ref), ListItemInputTypeModule (upval)
		if not FlagsModule.FoundationListItemDecoupledInput then
			return nil
		elseif Frame.input == nil then
			if HasOnActivated then
				local OnActivated = Frame.onActivated
				
				return {
					type = OnActivated.inputType or ListItemInputTypeModule.Chevron,
					isChecked = OnActivated.isChecked
				}
			else
				return if Frame.onActivated == nil then nil else { type = ListItemInputTypeModule.Chevron }
			end
		elseif typeof(Frame.input) == "table" then
			local Input = Frame.input
			
			return {
				type = Input.type,
				isChecked = Input.isChecked,
				onActivated = Input.onActivated
			}
		else
			return { type = Frame.input }
		end
	end, { Frame.onActivated, Frame.input, HasOnActivated })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: HasOnActivated (ref), Frame (ref)
		return if HasOnActivated then Frame.onActivated.inputType else nil
	end, { Frame.onActivated, HasOnActivated })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: HasOnActivated (ref), Frame (ref)
		return if HasOnActivated then Frame.onActivated.isChecked else nil
	end, { Frame.onActivated, HasOnActivated })
	UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: Frame (ref)
		return if typeof(Frame.title) == "string" then Frame.title elseif typeof(Frame.title) == "table" then Frame.title.title else nil
	end, { Frame.title })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: Frame (ref)
		return if typeof(Frame.title) == "table" then if Frame.title.title == nil then nil else Frame.title.metadata else nil
	end, { Frame.title })
	local UseMemoResult6 = ReactModule.useMemo(function(): string
		-- upvalues: UseMemoResult4 (ref)
		return UseMemoResult4 and string.gsub(UseMemoResult4, "%s+", "-") or ""
	end, { UseMemoResult4 })
	Frame.testId = if Frame.testId then Frame.testId else (("" .. tostring(UseListModuleResult.testId)) .. "--item-") .. tostring(UseMemoResult6)
	local IsNotTypeMatch: boolean = if FlagsModule.FoundationListItemDecoupledInput then UseMemoResult1 ~= nil and UseMemoResult1.type ~= ListItemInputTypeModule.None else Frame.onActivated ~= nil
	local Type = if FlagsModule.FoundationListItemDecoupledInput then if UseMemoResult1 then UseMemoResult1.type else nil else UseMemoResult2
	local IsChecked = if FlagsModule.FoundationListItemDecoupledInput then if UseMemoResult1 then UseMemoResult1.isChecked else nil else UseMemoResult3
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: FlagsModule (upval), UseMemoResult1 (ref), Callback (ref)
		if FlagsModule.FoundationListItemDecoupledInput and UseMemoResult1 and UseMemoResult1.onActivated then
			UseMemoResult1.onActivated(p2)
			
			return
		end
		if Callback then
			Callback()
		end
	end, { UseMemoResult1, Callback })
	Callback1 = UseResult
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: Callback1 (ref)
		Callback1(p2 == "radio")
	end, { Callback1 })
	local LayoutOrder = Frame.LayoutOrder
	local Small = nil
	
	if UseListModuleResult.isContained then
		Small = UseTokensModuleResult.Padding.Small
	else
		local _UDim = UDim.new(0, if UseListModuleResult.hasMargin then UseTokensModuleResult.Padding.Small else -UseTokensModuleResult.Padding.Small)
		local _UDim1 = UDim.new(0, if UseListModuleResult.hasMargin then UseTokensModuleResult.Padding.Small else -UseTokensModuleResult.Padding.Small)
		local CResultEntry = CResult[3]
		
		if CResult[1] ~= _UDim or CResult[2] ~= _UDim1 then
			CResultEntry = { left = _UDim, right = _UDim1 }
			CResult[1] = _UDim
			CResult[2] = _UDim1
			CResult[3] = CResultEntry
		end
		Small = CResultEntry
	end
	local OnSecondaryActivated = Frame.onSecondaryActivated
	local HasMargin = UseListModuleResult.hasMargin
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= HasMargin then
		CResultEntry1 = {
			["size-full-0 auto-y radius-medium"] = true,
			["margin-x-small"] = UseListModuleResult.hasMargin,
			["padding-x-small"] = not UseListModuleResult.hasMargin
		}
		CResult[4] = HasMargin
		CResult[5] = CResultEntry1
	end
	local TestId = Frame.testId
	local LeadingContainer = nil
	
	if Frame.leading then
		local Leading = Frame.leading
		local Text = ("" .. tostring(Frame.testId)) .. "--leading-accessory"
		local Leading1 = WithDefaultsModuleResult.leading
		local CResultEntry = CResult[9]
		
		if CResult[6] ~= Leading1 or CResult[7] ~= Size or CResult[8] ~= Text then
			CResultEntry = ReactCompilerRuntimeModule.jsx(ListAccessoryModule, {
				LayoutOrder = 0,
				config = Leading,
				size = Size,
				testId = Text
			})
			CResult[6] = Leading1
			CResult[7] = Size
			CResult[8] = Text
			CResult[9] = CResultEntry
		end
		LeadingContainer = CResultEntry
	else
		LeadingContainer = nil
	end
	local CResultEntry = CResult[11]
	
	if CResult[10] ~= Entry then
		CResultEntry = {
			["col fill auto-y padding-y-xsmall"] = true,
			[Entry] = true
		}
		CResult[10] = Entry
		CResult[11] = CResultEntry
	end
	local TitleContainer = nil
	if UseMemoResult4 then
		local Title = nil
		if UseMemoResult4 then
			local EscapeRichTextModuleResult = EscapeRichTextModule(UseMemoResult4)
			local Tag = UseListItemVariantsModuleResult.title.tag
			local CResultEntry2 = CResult[14]
			
			if CResult[12] ~= Tag or CResult[13] ~= EscapeRichTextModuleResult then
				CResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
					RichText = true,
					LayoutOrder = 0,
					Text = EscapeRichTextModuleResult,
					tag = Tag
				})
				CResult[12] = Tag
				CResult[13] = EscapeRichTextModuleResult
				CResult[14] = CResultEntry2
			end
			Title = CResultEntry2
		else
			Title = nil
		end
		local Metadata = nil
		if UseMemoResult5 then
			local Tag = UseListItemVariantsModuleResult.metadata.tag
			local JsxResult13 = CResult[17]
			
			if CResult[15] ~= Tag or CResult[16] ~= UseMemoResult5 then
				JsxResult13 = ReactCompilerRuntimeModule.jsx(TextModule, {
					RichText = true,
					LayoutOrder = 1,
					Text = UseMemoResult5,
					tag = Tag
				})
				CResult[15] = Tag
				CResult[16] = UseMemoResult5
				CResult[17] = JsxResult13
			end
			Metadata = JsxResult13
		else
			Metadata = nil
		end
		local CResultEntry3 = CResult[20]
		
		if CResult[18] ~= Title or CResult[19] ~= Metadata then
			CResultEntry3 = ReactModule.createElement(ViewModule, JsxResults[2], { Title = Title, Metadata = Metadata })
			CResult[18] = Title
			CResult[19] = Metadata
			CResult[20] = CResultEntry3
		end
		TitleContainer = CResultEntry3
	else
		TitleContainer = nil
	end
	local Description = Frame.description
	local Description3 = nil
	
	if Description then
		local Description1 = Frame.description
		local Tag = UseListItemVariantsModuleResult.description.tag
		local Description2 = WithDefaultsModuleResult.description
		local JsxResult8 = CResult[23]
		
		if CResult[21] ~= Description2 or CResult[22] ~= Tag then
			JsxResult8 = ReactCompilerRuntimeModule.jsx(TextModule, {
				RichText = true,
				LayoutOrder = 1,
				Text = Description1,
				tag = Tag
			})
			CResult[21] = Description2
			CResult[22] = Tag
			CResult[23] = JsxResult8
		end
		Description3 = JsxResult8
	else
		Description3 = Description
	end
	local JsxResult11 = CResult[27]
	
	if CResult[24] ~= CResultEntry or CResult[25] ~= TitleContainer or CResult[26] ~= Description3 then
		JsxResult11 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = CResultEntry }, {
			TitleContainer = TitleContainer,
			Description = Description3
		})
		CResult[24] = CResultEntry
		CResult[25] = TitleContainer
		CResult[26] = Description3
		CResult[27] = JsxResult11
	end
	local TrailingContainer = nil
	if Frame.trailing then
		local Trailing = Frame.trailing
		local Trailing1 = WithDefaultsModuleResult.trailing
		local CResultEntry4 = CResult[29]
		
		if CResult[28] ~= Trailing1 then
			CResultEntry4 = ReactModule.createElement(ViewModule, JsxResults[3], Trailing)
			CResult[28] = Trailing1
			CResult[29] = CResultEntry4
		end
		TrailingContainer = CResultEntry4
	else
		TrailingContainer = nil
	end
	local ActivatedIconContainer = nil
	if IsNotTypeMatch then
		local NoType = Type == nil
		local ActivatedIcon = nil
		
		if if NoType then NoType else FlagsModule.FoundationListItemDecoupledInput and Type == ListItemInputTypeModule.Chevron then
			local Size1 = UseListItemVariantsModuleResult.icon.size
			local Text = ("" .. tostring(Frame.testId)) .. "--activated-icon"
			local JsxResult7 = CResult[42]
			
			if CResult[40] ~= Size1 or CResult[41] ~= Text then
				JsxResult7 = ReactCompilerRuntimeModule.jsx(IconModule, {
					name = BuilderIconsModule.Icon.ChevronLargeRight,
					size = Size1,
					testId = Text
				})
				CResult[40] = Size1
				CResult[41] = Text
				CResult[42] = JsxResult7
			end
			ActivatedIcon = JsxResult7
		else
			local JsxResult3 = nil
			if Type == ListItemInputTypeModule.Radio then
				local Radio: string = if IsChecked then "radio" else ""
				local _ = CResult[38]
				local JsxResult2 = CResult[39]
				
				if CResult[35] ~= Size or CResult[36] ~= UseResult1 or CResult[37] ~= Radio then
					local JsxResult1 = ReactCompilerRuntimeModule.jsx(RadioGroupModule.Item, { value = "radio", label = "", size = Size })
					JsxResult2 = ReactCompilerRuntimeModule.jsx(RadioGroupModule.Root, {
						Selectable = false,
						value = Radio,
						onValueChanged = UseResult1
					}, JsxResult1)
					CResult[35] = Size
					CResult[36] = UseResult1
					CResult[37] = Radio
					CResult[38] = JsxResult1
					CResult[39] = JsxResult2
				end
				JsxResult3 = JsxResult2
			else
				local CheckboxModule1 = if Type == ListItemInputTypeModule.Checkbox then CheckboxModule else ToggleModule
				local JsxResult = CResult[34]
				
				if CResult[30] ~= Size or CResult[31] ~= IsChecked or CResult[32] ~= UseResult or CResult[33] ~= CheckboxModule1 then
					JsxResult = ReactCompilerRuntimeModule.jsx(CheckboxModule1, {
						label = "",
						Selectable = false,
						onActivated = Callback1,
						isChecked = IsChecked,
						size = Size
					})
					CResult[30] = Size
					CResult[31] = IsChecked
					CResult[32] = UseResult
					CResult[33] = CheckboxModule1
					CResult[34] = JsxResult
				end
				JsxResult3 = JsxResult
			end
			ActivatedIcon = JsxResult3
		end
		local Element = CResult[44]
		
		if CResult[43] ~= ActivatedIcon then
			Element = ReactModule.createElement(ViewModule, JsxResults[4], { ActivatedIcon = ActivatedIcon })
			CResult[43] = ActivatedIcon
			CResult[44] = Element
		end
		ActivatedIconContainer = Element
	else
		ActivatedIconContainer = nil
	end
	local OnSecondaryActivated1 = WithDefaultsModuleResult.onSecondaryActivated
	local TestId1 = WithDefaultsModuleResult.testId
	local _ = CResult[54]
	local _ = CResult[55]
	local _ = CResult[56]
	local JsxResult6 = CResult[57]
	
	if CResult[45] ~= OnSecondaryActivated1 or (CResult[46] ~= TestId1 or CResult[47] ~= UseMemoResult or CResult[48] ~= Small or CResult[49] ~= CResultEntry1 or CResult[50] ~= LeadingContainer or CResult[51] ~= JsxResult11 or CResult[52] ~= TrailingContainer or CResult[53] ~= ActivatedIconContainer) then
		local Element = ReactModule.createElement(ViewModule, JsxResults[1], {
			TextContainer = JsxResult11,
			TrailingContainer = TrailingContainer,
			ActivatedIconContainer = ActivatedIconContainer
		})
		local JsxResult4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small radius-medium",
			testId = TestId
		}, { LeadingContainer = LeadingContainer, Content = Element })
		local JsxResult5 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			onActivated = Callback,
			onSecondaryActivated = OnSecondaryActivated,
			tag = CResultEntry1
		}, { ListItem = JsxResult4 })
		JsxResult6 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "size-full-0 auto-y padding-y-xsmall",
			LayoutOrder = 1,
			padding = Small
		}, { ListItemContainer = JsxResult5 })
		CResult[45] = OnSecondaryActivated1
		CResult[46] = TestId1
		CResult[47] = UseMemoResult
		CResult[48] = Small
		CResult[49] = CResultEntry1
		CResult[50] = LeadingContainer
		CResult[51] = JsxResult11
		CResult[52] = TrailingContainer
		CResult[53] = ActivatedIconContainer
		CResult[54] = Element
		CResult[55] = JsxResult4
		CResult[56] = JsxResult5
		CResult[57] = JsxResult6
	end
	local Divider = nil
	if UseListModuleResult.hasDivider and Frame.LayoutOrder ~= UseListModuleResult.lastLayoutOrder then
		local JsxResult12 = nil
		if UseListModuleResult.isInset then
			local _UDim2 = UDim2.fromOffset((if UseListModuleResult.hasMargin then UseTokensModuleResult.Padding.Small + UseTokensModuleResult.Margin.Small else 0) + (if Frame.leading then Icon.container.Size.X.Offset + UseTokensModuleResult.Gap.Medium else 0), 0)
			local JsxResult = CResult[59]
			
			if CResult[58] ~= _UDim2 then
				JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 0, Size = _UDim2 })
				CResult[58] = _UDim2
				CResult[59] = JsxResult
			end
			local JsxResult14 = JsxResults[7]
			
			if JsxResults[6] == false then
				local Element = ReactModule.createElement(DividerModule, nil)
				JsxResult14 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "fill auto-y", LayoutOrder = 1 }, Element)
				JsxResults[6] = Element
				JsxResults[7] = JsxResult14
			end
			local CResultEntry5 = CResult[61]
			
			if CResult[60] ~= JsxResult then
				CResultEntry5 = ReactModule.createElement(ViewModule, JsxResults[5], { LeadingSpacer = JsxResult, DividerLine = JsxResult14 })
				CResult[60] = JsxResult
				CResult[61] = CResultEntry5
			end
			JsxResult12 = CResultEntry5
		else
			local JsxResult9 = JsxResults[8]
			
			if JsxResult9 == false then
				JsxResult9 = ReactCompilerRuntimeModule.jsx(DividerModule, { LayoutOrder = 2 })
				JsxResults[8] = JsxResult9
			end
			JsxResult12 = JsxResult9
		end
		Divider = JsxResult12
	else
		Divider = nil
	end
	local LayoutOrder1 = WithDefaultsModuleResult.LayoutOrder
	local JsxResult10 = CResult[66]
	
	if CResult[62] ~= Ref or CResult[63] ~= LayoutOrder1 or CResult[64] ~= JsxResult6 or CResult[65] ~= Divider then
		JsxResult10 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = LayoutOrder,
			ref = Ref
		}, { HoverWrapper = JsxResult6, Divider = Divider })
		CResult[62] = Ref
		CResult[63] = LayoutOrder1
		CResult[64] = JsxResult6
		CResult[65] = Divider
		CResult[66] = JsxResult10
	end
	return JsxResult10
end))