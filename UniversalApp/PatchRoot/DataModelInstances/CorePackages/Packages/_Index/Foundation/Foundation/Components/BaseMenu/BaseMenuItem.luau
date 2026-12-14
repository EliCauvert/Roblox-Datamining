local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local LoggerModule = require(Foundation.Utility.Logger)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Foundation.Components.Icon)
local PopoverModule = require(Foundation.Components.Popover)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseComposedRefFunction = require(Parent.ReactUtils).useComposedRef
local _ = require(Foundation.Enums.InputSize)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local FlagsModule = require(Foundation.Utility.Flags)
local BaseMenuItemAccessoryModule = require(script.Parent.BaseMenuItemAccessory)
local BaseMenuContextModule = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainerModule = require(script.Parent.BaseMenuScrollContainer)
local UseBaseMenuItemVariantsModule = require(script.Parent.useBaseMenuItemVariants)
local UseMenuItemHoverModule = require(script.Parent.useMenuItemHover)
local config = { isChecked = false }

local function _(IconName)
	return if IconName == nil then nil elseif type(IconName) == "string" then { iconName = IconName } else IconName
end

local InputSink = (function()
	-- upvalues: FlagsModule (copy)
	if not FlagsModule.FoundationGuiObjectInputSinkProperty then
		return nil
	end
	local Success, Result = pcall(game.GetEngineFeature, game, "GuiObjectInputSink")
	
	if Success and Result then
		local Success1, Result1 = pcall(function()
			return Enum.InputSink.All
		end)
		
		return if Success1 then Result1 else nil
	else
		return nil
	end
end)()

local _ = function(p1, p2)
	return {
		left = UDim.new(0, (if p2 then p1.paddingLeftWithCheck else p1.paddingLeftWithoutCheck) or 0),
		right = UDim.new(0, p1.paddingRight or 0)
	}
end

local list = {
	function(IconName)
		return if IconName == nil then nil elseif type(IconName) == "string" then { iconName = IconName } else IconName
	end,
	function(p1, p2)
		return {
			left = UDim.new(0, (if p2 then p1.paddingLeftWithCheck else p1.paddingLeftWithoutCheck) or 0),
			right = UDim.new(0, p1.paddingRight or 0)
		}
	end,
	{ FlexMode = Enum.UIFlexMode.Fill }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), BaseMenuContextModule (copy), UseTokensModule (copy), list (copy), UseBaseMenuItemVariantsModule (copy), UseMenuItemHoverModule (copy), LoggerModule (copy), UseBindableModule (copy), UseComposedRefFunction (copy), IconModule (copy), BuilderIconsModule (copy), ViewModule (copy), BaseMenuItemAccessoryModule (copy), TextModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), BaseMenuScrollContainerModule (copy), InputSink (copy), PopoverModule (copy), PopoverSideModule (copy), PopoverAlignModule (copy), RadiusModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseContextResult = nil
	local Tokens = nil
	local Size1 = nil
	local Depth = nil
	local HasChildren = nil
	local IsOpen = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseResult = nil
	local HasAccessory = nil
	local CResult = ReactCompilerRuntimeModule.c(77)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseContextResult = ReactModule.useContext(BaseMenuContextModule)
	local IsHasLeading = if WithDefaultsModuleResult1.menuHasLeading == nil then UseContextResult.hasLeading == true else WithDefaultsModuleResult1.menuHasLeading
	local IsIsChecked = if WithDefaultsModuleResult1.menuHasCheck == nil then WithDefaultsModuleResult1.isChecked == true else WithDefaultsModuleResult1.menuHasCheck
	local UseTokensModuleResult = UseTokensModule()
	Tokens = UseTokensModuleResult
	local Size = WithDefaultsModuleResult1.size or UseContextResult.size
	Size1 = Size
	Depth = UseContextResult.depth
	HasChildren = WithDefaultsModuleResult1.children ~= nil
	local IsHoverOpenPathEntryMatch: boolean = HasChildren and UseContextResult.hoverOpenPath[Depth] == WithDefaultsModuleResult1.id
	IsOpen = IsHoverOpenPathEntryMatch
	local Accessory = list[1](WithDefaultsModuleResult1.leading or WithDefaultsModuleResult1.icon)
	local Accessory1 = list[1](WithDefaultsModuleResult1.trailing)
	local HasMaxHeight = UseContextResult.maxHeight ~= nil
	local UseBaseMenuItemVariantsModuleResult = UseBaseMenuItemVariantsModule(Tokens, Size1, HasMaxHeight)
	local UseRefResult = ReactModule.useRef(nil)
	local NoHasChildren: boolean = WithDefaultsModuleResult1.isChecked == true and not HasChildren
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (ref)
		UseStateResult2(true)
	end, {})
	HasAccessory = Accessory ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasAccessory (ref), UseContextResult (ref)
		if HasAccessory and UseContextResult.setHasLeading then
			UseContextResult.setHasLeading()
		end
	end, { HasAccessory, UseContextResult.setHasLeading })
	UseMenuItemHoverModule({
		itemRef = UseRefResult,
		id = WithDefaultsModuleResult1.id,
		depth = Depth,
		isSubmenu = HasChildren,
		isDisabled = WithDefaultsModuleResult1.isDisabled,
		hoverOpenAtDepth = UseContextResult.hoverOpenAtDepth,
		hoverCloseAtDepth = UseContextResult.hoverCloseAtDepth
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: HasChildren (ref), WithDefaultsModuleResult1 (ref), UseContextResult (ref), IsOpen (ref), Depth (ref), LoggerModule (upval)
		if not HasChildren then
			if UseContextResult.hoverReset then
				UseContextResult.hoverReset()
			end
			local OnActivated: (any) -> () = if WithDefaultsModuleResult1.onActivated then WithDefaultsModuleResult1.onActivated else UseContextResult.onActivated
			
			if OnActivated then
				OnActivated(WithDefaultsModuleResult1.id)
			else
				LoggerModule:warning("Menu should have either onActivated on itself or on all of its children")
			end
			if Depth > 1 and UseContextResult.onNestedLeafActivated then
				UseContextResult.onNestedLeafActivated()
			end
		elseif WithDefaultsModuleResult1.isDisabled then return end
		if UseContextResult.hoverOpenAtDepth and not IsOpen then
			UseContextResult.hoverOpenAtDepth(Depth, WithDefaultsModuleResult1.id, true)
			
			return
		end
	end, {
		HasChildren, WithDefaultsModuleResult1.isDisabled, IsOpen, Depth,
		WithDefaultsModuleResult1.id, WithDefaultsModuleResult1.onActivated,
		UseContextResult.onActivated, UseContextResult.onNestedLeafActivated,
		UseContextResult.hoverOpenAtDepth, UseContextResult.hoverReset
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (ref)
		if UseContextResult.hoverReset then
			UseContextResult.hoverReset()
		end
	end, { UseContextResult.hoverReset })
	local UseBindableModuleResult = UseBindableModule(UseContextResult.maxHeight)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Tokens (ref)
		return {
			radius = UDim.new(0, Tokens.Radius.Small),
			offset = Tokens.Size.Size_200,
			borderWidth = Tokens.Stroke.Thicker
		}
	end, { Tokens })
	local UseComposedRefResult = UseComposedRefFunction(UseRefResult, p2)
	local Container = UseBaseMenuItemVariantsModuleResult.container
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= IsIsChecked or CResult[2] ~= Container then
		CResultEntry = list[2](UseBaseMenuItemVariantsModuleResult.container, IsIsChecked)
		CResult[1] = IsIsChecked
		CResult[2] = Container
		CResult[3] = CResultEntry
	end
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= true then
		CResultEntry1 = {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 0),
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		CResult[4] = true
		CResult[5] = CResultEntry1
	end
	local Gap = UseBaseMenuItemVariantsModuleResult.wrapper and UseBaseMenuItemVariantsModuleResult.wrapper.gap or 0
	local Check = nil
	
	if IsIsChecked then
		local Text = (("" .. tostring(UseBaseMenuItemVariantsModuleResult.slotAlign.tag)) .. " ") .. tostring(UseBaseMenuItemVariantsModuleResult.check.tag)
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--check-column"
		local Check1 = nil
		
		if NoHasChildren then
			local Style = UseBaseMenuItemVariantsModuleResult.check.style
			local Size3 = UseBaseMenuItemVariantsModuleResult.check.size
			local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--checkmark"
			local CResultEntry2 = CResult[9]
			
			if CResult[6] ~= Size3 or CResult[7] ~= Style or CResult[8] ~= Text2 then
				CResultEntry2 = ReactCompilerRuntimeModule.jsx(IconModule, {
					name = BuilderIconsModule.Icon.Check,
					style = Style,
					size = Size3,
					testId = Text2
				})
				CResult[6] = Size3
				CResult[7] = Style
				CResult[8] = Text2
				CResult[9] = CResultEntry2
			end
			Check1 = CResultEntry2
		else
			Check1 = nil
		end
		local CResultEntry4 = CResult[13]
		
		if CResult[10] ~= Text or CResult[11] ~= Text1 or CResult[12] ~= Check1 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Text, testId = Text1 }, { Check = Check1 })
			CResult[10] = Text
			CResult[11] = Text1
			CResult[12] = Check1
			CResult[13] = CResultEntry4
		end
		Check = CResultEntry4
	else
		Check = nil
	end
	local Leading = nil
	if Accessory == nil then
		if IsHasLeading then
			local Text6 = (("" .. tostring(UseBaseMenuItemVariantsModuleResult.slotAlign.tag)) .. " ") .. tostring(UseBaseMenuItemVariantsModuleResult.icon.tag)
			local CResultEntry3 = CResult[15]
			
			if CResult[14] ~= Text6 then
				CResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Text6 })
				CResult[14] = Text6
				CResult[15] = CResultEntry3
			end
			Leading = CResultEntry3
		else
			Leading = nil
		end
	else
		local Icon = UseBaseMenuItemVariantsModuleResult.icon
		local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--leading"
		local JsxResult2 = CResult[21]
		
		if CResult[16] ~= UseTokensModuleResult or CResult[17] ~= Size or CResult[18] ~= Accessory or (CResult[19] ~= Icon or CResult[20] ~= Text3) then
			JsxResult2 = ReactCompilerRuntimeModule.jsx(BaseMenuItemAccessoryModule, {
				LayoutOrder = 1,
				accessory = Accessory,
				iconVariant = Icon,
				size = Size1,
				tokens = Tokens,
				testId = Text3
			})
			CResult[16] = UseTokensModuleResult
			CResult[17] = Size
			CResult[18] = Accessory
			CResult[19] = Icon
			CResult[20] = Text3
			CResult[21] = JsxResult2
		end
		Leading = JsxResult2
	end
	local Text4 = WithDefaultsModuleResult1.text
	local Tag2 = UseBaseMenuItemVariantsModuleResult.text.tag
	local Text5 = WithDefaultsModuleResult.text
	local JsxResult = CResult[24]
	
	if CResult[22] ~= Text5 or CResult[23] ~= Tag2 then
		JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, { LayoutOrder = 2, Text = Text4, tag = Tag2 })
		CResult[22] = Text5
		CResult[23] = Tag2
		CResult[24] = JsxResult
	end
	local Trailing = nil
	if HasChildren then
		local Style = UseBaseMenuItemVariantsModuleResult.check.style
		local Size4 = UseBaseMenuItemVariantsModuleResult.chevron.size
		local Text7 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--chevron"
		local CResultEntry5 = CResult[34]
		
		if CResult[31] ~= Style or CResult[32] ~= Size4 or CResult[33] ~= Text7 then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = 3,
				name = BuilderIconsModule.Icon.ChevronSmallRight,
				style = Style,
				size = Size4,
				testId = Text7
			})
			CResult[31] = Style
			CResult[32] = Size4
			CResult[33] = Text7
			CResult[34] = CResultEntry5
		end
		Trailing = CResultEntry5
	elseif Accessory1 == nil then
		Trailing = nil
	else
		local Icon = UseBaseMenuItemVariantsModuleResult.icon
		local Text8 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--trailing"
		local CResultEntry6 = CResult[30]
		
		if CResult[25] ~= UseTokensModuleResult or CResult[26] ~= Size or CResult[27] ~= Accessory1 or CResult[28] ~= Icon or CResult[29] ~= Text8 then
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(BaseMenuItemAccessoryModule, {
				LayoutOrder = 3,
				accessory = Accessory1,
				iconVariant = Icon,
				size = Size1,
				tokens = Tokens,
				testId = Text8
			})
			CResult[25] = UseTokensModuleResult
			CResult[26] = Size
			CResult[27] = Accessory1
			CResult[28] = Icon
			CResult[29] = Text8
			CResult[30] = CResultEntry6
		end
		Trailing = CResultEntry6
	end
	local Tag = UseBaseMenuItemVariantsModuleResult.container.tag
	local CResultEntry2 = CResult[41]
	
	if CResult[35] ~= WithDefaultsModuleResult or CResult[36] ~= Tag or CResult[37] ~= UseResult1 or CResult[38] ~= UseMemoResult or CResult[39] ~= UseComposedRefResult or CResult[40] ~= CResultEntry then
		local DISABLEDTRANSPARENCY = if WithDefaultsModuleResult1.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil
		local IsDisabled = WithDefaultsModuleResult1.isDisabled
		local NoIsDisabled = not WithDefaultsModuleResult1.isDisabled
		local CResultEntry3 = CResult[43]
		
		if CResult[42] ~= NoIsDisabled then
			CResultEntry3 = { Selectable = NoIsDisabled }
			CResult[42] = NoIsDisabled
			CResult[43] = CResultEntry3
		end
		CResultEntry2 = WithCommonPropsModule(WithDefaultsModuleResult1, {
			GroupTransparency = DISABLEDTRANSPARENCY,
			isDisabled = IsDisabled,
			onActivated = UseResult1,
			selection = CResultEntry3,
			cursor = UseMemoResult,
			tag = UseBaseMenuItemVariantsModuleResult.container.tag,
			padding = CResultEntry,
			layout = CResultEntry1,
			ref = UseComposedRefResult
		})
		CResult[35] = WithDefaultsModuleResult
		CResult[36] = Tag
		CResult[37] = UseResult1
		CResult[38] = UseMemoResult
		CResult[39] = UseComposedRefResult
		CResult[40] = CResultEntry
		CResult[41] = CResultEntry2
	end
	local _UDim = UDim.new(0, Gap)
	local _ = CResult[50]
	local Element = CResult[51]
	
	if CResult[44] ~= JsxResult or (CResult[45] ~= CResultEntry2 or CResult[46] ~= _UDim or CResult[47] ~= Check or CResult[48] ~= Leading or CResult[49] ~= Trailing) then
		local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			tag = "auto-xy",
			flexItem = list[3],
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = _UDim,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}, {
			Leading = Leading,
			Title = JsxResult,
			Trailing = Trailing
		})
		Element = ReactModule.createElement(ViewModule, CResultEntry2, { Check = Check, Wrapper = JsxResult1 })
		CResult[44] = JsxResult
		CResult[45] = CResultEntry2
		CResult[46] = _UDim
		CResult[47] = Check
		CResult[48] = Leading
		CResult[49] = Trailing
		CResult[50] = JsxResult1
		CResult[51] = Element
	end
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseContextResult (ref), Size1 (ref), UseStateResult (ref), UseResult (ref), Depth (ref)
		return {
			onActivated = UseContextResult.onActivated,
			onNestedLeafActivated = UseContextResult.onNestedLeafActivated,
			size = Size1,
			hasLeading = UseStateResult,
			setHasLeading = UseResult,
			hoverOpenPath = UseContextResult.hoverOpenPath,
			hoverOpenAtDepth = UseContextResult.hoverOpenAtDepth,
			hoverCloseAtDepth = UseContextResult.hoverCloseAtDepth,
			hoverReset = UseContextResult.hoverReset,
			depth = Depth + 1,
			maxHeight = UseContextResult.maxHeight
		}
	end, {
		UseContextResult.onActivated, UseContextResult.onNestedLeafActivated, Size1,
		UseStateResult, UseContextResult.hoverOpenPath,
		UseContextResult.hoverOpenAtDepth, UseContextResult.hoverCloseAtDepth,
		UseContextResult.hoverReset, Depth, UseContextResult.maxHeight
	})
	
	if not HasChildren then
		return Element
	end
	local Standard = Tokens.Stroke.Standard
	local Size2: number = UseBaseMenuItemVariantsModuleResult.groupPadding.size
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local CResultEntry11 = CResult[54]
	
	if CResult[52] ~= Children1 or CResult[53] ~= UseMemoResult1 then
		CResultEntry11 = ReactCompilerRuntimeModule.jsx(BaseMenuContextModule.Provider, { value = UseMemoResult1 }, Children)
		CResult[52] = Children1
		CResult[53] = UseMemoResult1
		CResult[54] = CResultEntry11
	end
	local JsxResult3 = nil
	if HasMaxHeight then
		local Tag1 = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
		local CResultEntry5 = CResult[61]
		
		if CResult[58] ~= Tag1 or CResult[59] ~= UseBindableModuleResult or CResult[60] ~= CResultEntry11 then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(BaseMenuScrollContainerModule, {
				maxHeight = UseBindableModuleResult,
				scrollViewProps = { tag = Tag1, InputSink = InputSink }
			}, CResultEntry11)
			CResult[58] = Tag1
			CResult[59] = UseBindableModuleResult
			CResult[60] = CResultEntry11
			CResult[61] = CResultEntry5
		end
		JsxResult3 = CResultEntry5
	else
		local Tag1 = UseBaseMenuItemVariantsModuleResult.submenuContent.tag
		local CResultEntry6 = CResult[57]
		
		if CResult[55] ~= Tag1 or CResult[56] ~= CResultEntry11 then
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Tag1, InputSink = InputSink }, CResultEntry11)
			CResult[55] = Tag1
			CResult[56] = CResultEntry11
			CResult[57] = CResultEntry6
		end
		JsxResult3 = CResultEntry6
	end
	local Text9 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--submenu"
	local CResultEntry7 = CResult[63]
	
	if CResult[62] ~= true then
		CResultEntry7 = ReactCompilerRuntimeModule.jsx(PopoverModule.Anchor, { anchorRef = UseRefResult })
		CResult[62] = true
		CResult[63] = CResultEntry7
	end
	local NewSize = Size2 / 2 + Standard
	local CResultEntry8 = CResult[65]
	
	if CResult[64] ~= NewSize then
		CResultEntry8 = { position = PopoverSideModule.Right, offset = NewSize }
		CResult[64] = NewSize
		CResult[65] = CResultEntry8
	end
	local Negated = -Size2
	local Surface200 = UseTokensModuleResult.Color.Surface.Surface_200
	local _ = CResult[73]
	local JsxResult1 = CResult[74]
	
	if CResult[66] ~= Surface200 or CResult[67] ~= IsHoverOpenPathEntryMatch or CResult[68] ~= UseResult2 or (CResult[69] ~= JsxResult3 or CResult[70] ~= Text9 or (CResult[71] ~= CResultEntry8 or CResult[72] ~= Negated)) then
		local JsxResult4 = ReactCompilerRuntimeModule.jsx(PopoverModule.Content, {
			hasArrow = false,
			side = CResultEntry8,
			align = { position = PopoverAlignModule.Start, offset = Negated },
			onPressedOutside = UseResult2,
			backgroundStyle = Tokens.Color.Surface.Surface_200,
			radius = RadiusModule.Medium
		}, JsxResult3)
		JsxResult1 = ReactCompilerRuntimeModule.jsx(PopoverModule.Root, { isOpen = IsOpen, testId = Text9 }, { Anchor = CResultEntry7, Content = JsxResult4 })
		CResult[66] = Surface200
		CResult[67] = IsHoverOpenPathEntryMatch
		CResult[68] = UseResult2
		CResult[69] = JsxResult3
		CResult[70] = Text9
		CResult[71] = CResultEntry8
		CResult[72] = Negated
		CResult[73] = JsxResult4
		CResult[74] = JsxResult1
	end
	local CResultEntry9 = CResult[77]
	
	if CResult[75] ~= Element or CResult[76] ~= JsxResult1 then
		CResultEntry9 = ReactModule.createElement(ReactModule.Fragment, nil, { Item = Element, Submenu = JsxResult1 })
		CResult[75] = Element
		CResult[76] = JsxResult1
		CResult[77] = CResultEntry9
	end
	return CResultEntry9
end))